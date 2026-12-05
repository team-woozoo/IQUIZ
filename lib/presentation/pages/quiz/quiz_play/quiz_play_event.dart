import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_answer_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_detail_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_session_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_submit_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_result/providers/quiz_result_route_arg.dart';

mixin class QuizPlayEvent {
  /// 이전 화면으로 돌아가며 돌아갈 화면이 없으면 업로드 화면으로 이동
  void onBackTapped(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      onUploadTapped(context);
    }
  }

  /// 현재 퀴즈의 상세 상태를 무효화해 조회를 다시 시도
  void onRetry(WidgetRef ref) => ref.invalidate(quizDetailProvider);

  /// [questionId]의 선택 답안을 [optionId]로 기록하고 정답 확인 상태로 변경
  /// 이미 확인한 문제의 답안은 변경하지 않음
  void onOptionTapped(WidgetRef ref, int questionId, int optionId) =>
      ref.read(quizSessionProvider.notifier).selectOption(questionId, optionId);

  /// 첫 문제가 아닌 경우 현재 위치를 이전 문제로 변경
  void onPreviousTapped(WidgetRef ref) =>
      ref.read(quizSessionProvider.notifier).previous();

  /// 현재 문제의 답안을 확인했다면 다음 문제로 이동
  /// 마지막 문제이면 답안을 제출하며 결과 화면으로 이동 중에는 중복 처리를 차단
  Future<void> onNextTapped(
    WidgetRef ref,
    QuizEntity quiz, {
    String? title,
  }) async {
    final session = ref.read(quizSessionProvider);
    final questionId = quiz.questions[session.index].questionId;
    if (!session.answers.containsKey(questionId) || session.openingResult) {
      return;
    }
    if (session.index == quiz.questions.length - 1) {
      await onSubmitTapped(ref, quiz, materialTitle: title);
    } else {
      ref.read(quizSessionProvider.notifier).next();
    }
  }

  /// 서버 제출 결과와 풀이 답안을 초기화하고 첫 문제로 이동
  void onRestartTapped(WidgetRef ref) {
    ref.read(quizSubmitProvider.notifier).reset();
    ref.read(quizSessionProvider.notifier).reset();
  }

  /// 선택 답안을 제출하고 채점 결과와 함께 결과 화면으로 이동
  /// 중복 제출·이동을 차단하며 결과 화면에서 다시 풀기를 선택하면 풀이 상태를 초기화
  Future<void> onSubmitTapped(
    WidgetRef ref,
    QuizEntity quiz, {
    String? materialTitle,
  }) async {
    final session = ref.read(quizSessionProvider);
    if (session.openingResult || ref.read(quizSubmitProvider).isLoading) {
      return;
    }
    final notifier = ref.read(quizSessionProvider.notifier);
    notifier.setOpeningResult(opening: true);
    final context = ref.context;
    final submittedAnswers = [
      for (final answer in session.answers.entries)
        QuizAnswerEntity(questionId: answer.key, optionId: answer.value),
    ];
    try {
      final result = await ref
          .read(quizSubmitProvider.notifier)
          .submit(quiz: quiz, answers: submittedAnswers);
      if (!context.mounted || result == null) return;
      final restart = await QuizResultRoute(
        quiz.quizId,
        $extra: QuizResultRouteArg(
          quiz: quiz,
          submission: result,
          answers: submittedAnswers,
          materialTitle: materialTitle,
        ),
      ).push<bool>(context);
      if (context.mounted && restart == true) onRestartTapped(ref);
    } finally {
      if (context.mounted) notifier.setOpeningResult(opening: false);
    }
  }

  /// 학습 자료 업로드 화면으로 이동
  void onUploadTapped(BuildContext context) => const UploadRoute().go(context);
}
