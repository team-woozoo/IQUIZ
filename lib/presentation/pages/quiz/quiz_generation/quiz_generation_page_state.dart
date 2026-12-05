import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_generation_status.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_request_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_upload_process.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

mixin class QuizGenerationPageState {
  /// 현재 진행 중인 생성 요청을 구독
  QuizUploadRequest activeRequest(WidgetRef ref) =>
      ref.watch(quizGenerationRequestProvider);

  /// 현재 업로드·문제 생성 진행 상태를 구독
  QuizGenerationState generationState(WidgetRef ref) {
    final source = ref.watch(quizGenerationRouteArgProvider).source;
    final request = activeRequest(ref);
    final materialId = request.materialId ?? source.materialId;
    final initial = QuizGenerationState.starting(
      materialId: materialId,
      conceptId: source.conceptId,
      jobId: request.resumeJobId,
    );
    final process = ref.watch(
      quizUploadProcessProvider(
        fileBytes: request.pdf?.bytes,
        fileName: request.pdf?.fileName,
        materialId: materialId,
        conceptId: source.conceptId,
        resumeJobId: request.resumeJobId,
        title: source.title,
        options: request.options,
      ),
    );
    return process.when(
      data: (value) => value,
      loading: () => initial,
      error: (error, _) => QuizGenerationState(
        status: QuizGenerationStatus.failed,
        initialStatus: initial.status,
        failedAt: initial.status,
        materialId: materialId,
        jobId: request.resumeJobId,
        retryJobId: request.resumeJobId,
        error: error is Exception ? error : Exception(error.toString()),
      ),
    );
  }
}
