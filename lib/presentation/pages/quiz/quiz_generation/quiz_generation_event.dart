import 'dart:async';

import 'package:flutter/material.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/presentation/pages/home/home_navigation.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

mixin class QuizGenerationEvent {
  void onRetryTapped(
    BuildContext context,
    ValueNotifier<QuizUploadRequest> activeRequest,
    QuizUploadRequest failedRequest,
    QuizGenerationState generation,
  ) {
    if (activeRequest.value != failedRequest) return;
    if (generation.isDuplicateUpload) {
      goToHome(context);
      return;
    }

    activeRequest.value = (
      pdf: failedRequest.pdf,
      materialId: generation.materialId,
      resumeJobId: generation.retryJobId,
      // 같은 설정으로 재시도해도 별도의 Provider 구독을 시작한다.
      options: QuizGenerationOptionsEntity(
        format: failedRequest.options.format,
        difficulty: failedRequest.options.difficulty,
      ),
    );
  }

  void onPlayTapped(
    BuildContext context,
    int quizId,
    QuizUploadRouteArg source,
  ) {
    final route = QuizRoute(quizId, title: source.title);
    if (source.source == QuizUploadSource.pdf) {
      route.go(context);
      return;
    }
    unawaited(route.push<void>(context));
  }
}
