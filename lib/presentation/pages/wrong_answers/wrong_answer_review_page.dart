import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/features/quiz/repositories/entities/wrong_answer_entity.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_feedback.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_question_content.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_toolbar.dart';
import 'package:iquiz/presentation/pages/wrong_answers/wrong_answer_review_event.dart';
import 'package:iquiz/presentation/pages/wrong_answers/wrong_answer_review_state.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:iquiz/presentation/widgets/button/base_bottom_navigation_bar.dart';

part 'widgets/wrong_answer_review_session.p.dart';

class WrongAnswerReviewPage extends BasePage
    with WrongAnswerReviewState, WrongAnswerReviewEvent {
  const WrongAnswerReviewPage({
    super.key,
    required this.questionId,
    this.question,
  });
  final int questionId;
  final WrongAnswerEntity? question;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) {
    final provided = question;
    if (provided != null && provided.questionId == questionId) {
      return _ReviewSession(key: ValueKey(questionId), item: provided);
    }
    return reviewItems(ref).when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => _unavailable(context, ref, failed: true),
      data: (items) {
        final item = findReviewItem(items, questionId);
        return item == null
            ? _unavailable(context, ref)
            : _ReviewSession(key: ValueKey(questionId), item: item);
      },
    );
  }

  Widget _unavailable(
    BuildContext context,
    WidgetRef ref, {
    bool failed = false,
  }) => Column(
    children: [
      QuizToolbar(onBack: () => onBackToNotes(context)),
      Expanded(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(failed ? '문제를 불러오지 못했어요.' : '이미 해결했거나 복습할 수 없는 문제예요.'),
              TextButton(
                onPressed: failed
                    ? () => onRetryReviewItem(ref)
                    : () => onBackToNotes(context),
                child: Text(failed ? '다시 시도' : '오답노트로 돌아가기'),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
