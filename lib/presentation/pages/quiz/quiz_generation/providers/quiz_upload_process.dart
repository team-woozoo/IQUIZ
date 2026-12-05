import 'dart:async';

import 'package:iquiz/app/di/quiz/quiz.dart';
import 'package:iquiz/core/exception/custom_exception.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_generation_status.enum.dart';
import 'package:iquiz/presentation/pages/home/providers/my_quizzes_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/providers/material/material_providers.dart';
import 'package:iquiz/presentation/providers/quiz/quiz_generation_activity_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_upload_process.g.dart';

// 업로드 요청이 자동 재시도로 중복 생성되지 않게 처리
Duration? _noRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noRetry)
class QuizUploadProcess extends _$QuizUploadProcess {
  @override
  Stream<QuizGenerationState> build({
    List<int>? fileBytes,
    String? fileName,
    int? materialId,
    int? conceptId,
    int? resumeJobId,
    required QuizGenerationOptionsEntity options,
    String? title,
  }) async* {
    final uploadFile = ref.read(uploadFileUseCaseProvider);
    final generateMaterial = ref.read(
      requestMaterialQuizGenerationUseCaseProvider,
    );
    final generateWeakness = ref.read(
      requestWeaknessQuizGenerationUseCaseProvider,
    );
    final watchGenerationJob = ref.read(watchGenerationJobUseCaseProvider);
    final initial = QuizGenerationState.starting(
      materialId: materialId,
      conceptId: conceptId,
      jobId: resumeJobId,
    );
    final initialStatus = initial.status;
    final uploadsPdf = initialStatus == QuizGenerationStatus.uploading;
    final hasPdf = fileBytes != null && fileName != null;
    if (uploadsPdf && !hasPdf) {
      throw const FormatException('문제를 생성할 자료를 선택해 주세요.');
    }
    final activity = ref.read(quizGenerationActivityProvider.notifier);
    // 업로드 화면을 나가도 완료될 때까지 작업과 SSE 구독을 유지
    final retention = ref.keepAlive();
    yield initial;
    if (!ref.mounted) {
      retention.close();
      return;
    }
    final materialTitle = title?.trim();
    final fallbackTitle = fileName == null
        ? '학습 자료'
        : fileName.toLowerCase().endsWith('.pdf')
        ? fileName.substring(0, fileName.length - 4)
        : fileName;
    Future<void> Function()? cancelEvents;
    bool materialDataRefreshed = false;
    final activityId = activity.start(
      title: materialTitle == null || materialTitle.isEmpty
          ? fallbackTitle
          : materialTitle,
      status: initialStatus,
      release: () {
        retention.close();
        final cancel = cancelEvents;
        if (cancel != null) unawaited(cancel());
      },
    );
    bool isActive() => ref.mounted && activity.contains(activityId);

    activity.retain(
      activityId,
      quizUploadProcessProvider(
        fileBytes: fileBytes,
        fileName: fileName,
        materialId: materialId,
        conceptId: conceptId,
        resumeJobId: resumeJobId,
        options: options,
        title: title,
      ),
    );
    int? uploadedMaterialId = materialId;
    int? activeJobId = resumeJobId;
    var operationStatus = initialStatus;
    try {
      if (uploadsPdf) {
        final result = await uploadFile(
          fileBytes: fileBytes!,
          fileName: fileName!,
          title: title,
        );
        if (!isActive()) return;
        uploadedMaterialId = result.getOrThrow();
        operationStatus = QuizGenerationStatus.requesting;
        activity.update(activityId, operationStatus);
        yield QuizGenerationState(
          status: operationStatus,
          initialStatus: initialStatus,
          materialId: uploadedMaterialId,
        );
        if (!isActive()) return;
      }
      final jobId =
          activeJobId ??
          (await switch (conceptId) {
            final id? => generateWeakness(conceptId: id, options: options),
            null => generateMaterial(
              materialId: uploadedMaterialId!,
              options: options,
            ),
          }).getOrThrow();
      if (!isActive()) return;
      activeJobId = jobId;
      operationStatus = QuizGenerationStatus.pending;
      activity.update(activityId, operationStatus);
      invalidateMaterialData(ref, materialId: uploadedMaterialId);
      yield QuizGenerationState(
        status: operationStatus,
        initialStatus: initialStatus,
        materialId: uploadedMaterialId,
        jobId: jobId,
      );
      if (!isActive()) return;

      final events = StreamIterator(watchGenerationJob(jobId: jobId));
      cancelEvents = events.cancel;
      while (await events.moveNext()) {
        if (!isActive()) return;
        final event = events.current;
        final job = event.getOrThrow();
        activity.update(activityId, job.status);
        if (job.status == QuizGenerationStatus.done) {
          ref.invalidate(myQuizzesProvider);
        }
        if (job.status.isFinished) {
          invalidateMaterialData(ref, materialId: uploadedMaterialId);
          materialDataRefreshed = true;
        }
        yield QuizGenerationState(
          status: job.status,
          initialStatus: initialStatus,
          failedAt: job.status == QuizGenerationStatus.failed
              ? QuizGenerationStatus.processing
              : null,
          materialId: uploadedMaterialId,
          jobId: job.jobId,
          quizId: job.quizId,
          error: job.error,
        );
        if (job.status.isFinished) {
          return;
        }
      }
      throw const FormatException('작업 완료 전에 진행 상태 연결이 종료되었습니다.');
    } catch (error) {
      if (!isActive()) return;
      yield QuizGenerationState(
        status: QuizGenerationStatus.failed,
        initialStatus: initialStatus,
        failedAt: operationStatus,
        materialId: uploadedMaterialId,
        jobId: activeJobId,
        retryJobId: error is JobNotFoundException ? null : activeJobId,
        error: error is Exception ? error : Exception(error.toString()),
      );
    } finally {
      await cancelEvents?.call();
      if (isActive()) {
        // 업로드 후 생성 요청 실패나 SSE 실패 시에도 자료를 다시 조회
        if (!materialDataRefreshed) {
          invalidateMaterialData(ref, materialId: uploadedMaterialId);
        }
        activity.finish(activityId);
      }
      retention.close();
    }
  }
}
