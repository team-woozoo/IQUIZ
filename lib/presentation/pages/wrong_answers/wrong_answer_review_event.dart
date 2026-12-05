import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/features/quiz/repositories/entities/wrong_answer_entity.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/my_wrong_answers_provider.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/wrong_answer_review_provider.dart';

mixin class WrongAnswerReviewEvent {
  void onBackToNotes(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      const WrongAnswersRoute().go(context);
    }
  }

  void onRetryReviewItem(WidgetRef ref) =>
      ref.invalidate(myWrongAnswersProvider);

  Future<void> onFinishReview(
    WidgetRef ref,
    WrongAnswerEntity item,
    int? optionId,
  ) async {
    final provider = wrongAnswerReviewProvider(item.questionId);
    final submission = ref.read(provider);
    if (submission.isLoading) return;

    final context = ref.context;
    if (submission.hasError) {
      onBackToNotes(context);
      return;
    }
    if (optionId == null) return;

    final result = await ref
        .read(provider.notifier)
        .submit(question: item, optionId: optionId);
    if (context.mounted && result != null) onBackToNotes(context);
  }
}
