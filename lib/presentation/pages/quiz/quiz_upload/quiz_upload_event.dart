import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/presentation/pages/home/home_navigation.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/quiz_upload_state.dart';

mixin class QuizUploadEvent {
  /// PDF 파일을 선택하고 바이트·파일명·선택 시각을 [form]에 저장
  Future<void> onSelectPdf(
    BuildContext context,
    QuizUploadFormState form,
  ) async {
    if (form.selectingFile.value || form.request.value != null) {
      return;
    }
    form.selectingFile.value = true;

    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      if (!context.mounted || files.isEmpty) {
        return;
      }
      final file = files.first;
      final bytes = await file.readAsBytes();
      if (!context.mounted) {
        return;
      }
      if (bytes.isEmpty) {
        throw const FormatException('빈 PDF입니다.');
      }
      form.selectedPdf.value = (
        bytes: bytes,
        fileName: file.name,
        selectedAt: DateTime.now(),
      );
      form.pages.value = null;
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PDF 파일을 선택하거나 읽는 중 오류가 발생했습니다.')),
        );
      }
    } finally {
      if (context.mounted) {
        form.selectingFile.value = false;
      }
    }
  }

  /// 선택한 생성 대상과 유형·난이도로 생성 요청을 시작
  void onUpload(QuizUploadFormState form, QuizUploadSource source) {
    final pdf = form.selectedPdf.value;
    if ((source == QuizUploadSource.pdf && pdf == null) ||
        form.selectingFile.value ||
        form.request.value != null) {
      return;
    }
    // 선택한 PDF 페이지 범위는 API 지원 전까지 폼에 보관한다.
    form.request.value = (
      pdf: pdf,
      materialId: null,
      resumeJobId: null,
      options: QuizGenerationOptionsEntity(
        format: form.format.value,
        difficulty: form.difficulty.value,
      ),
    );
  }

  /// 이전 시도에서 받은 자료·작업 ID를 이어서 사용
  void onRetryUpload(
    BuildContext context,
    QuizUploadFormState form,
    QuizUploadRequest request,
    QuizGenerationState generation,
  ) {
    if (form.request.value != request) return;
    if (generation.isDuplicateUpload) {
      goToHome(context);
      return;
    }
    form.request.value = (
      pdf: request.pdf,
      materialId: generation.materialId,
      resumeJobId: generation.retryJobId,
      options: QuizGenerationOptionsEntity(
        format: request.options.format,
        difficulty: request.options.difficulty,
      ),
    );
  }

  void onBackTapped(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      goToHome(context);
    }
  }

  /// 생성된 퀴즈의 풀이 화면으로 이동
  void onQuizTapped(
    BuildContext context,
    int quizId,
    QuizUploadRouteArg argument,
  ) {
    final route = QuizRoute(quizId, title: argument.title);
    if (argument.source == QuizUploadSource.pdf) {
      route.go(context);
    } else {
      unawaited(route.push<void>(context));
    }
  }
}
