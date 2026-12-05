import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/presentation/pages/home/home_navigation.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_request_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

mixin class QuizGenerationEvent {
  void onRetryTapped(
    WidgetRef ref,
    QuizUploadRequest failedRequest,
    QuizGenerationState generation,
  ) {
    if (ref.read(quizGenerationRequestProvider) != failedRequest) return;
    if (generation.isDuplicateUpload) {
      goToHome(ref.context);
      return;
    }
    ref
        .read(quizGenerationRequestProvider.notifier)
        .retry(failedRequest, generation);
  }

  void onPlayTapped(WidgetRef ref, int quizId) {
    final source = ref.read(quizGenerationRouteArgProvider).source;
    final route = QuizRoute(quizId, title: source.title);
    if (source.source == QuizUploadSource.pdf) {
      route.go(ref.context);
      return;
    }
    unawaited(route.push<void>(ref.context));
  }
}
