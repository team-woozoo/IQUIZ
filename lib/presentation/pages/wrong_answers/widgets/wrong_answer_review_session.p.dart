part of '../wrong_answer_review_page.dart';

class _ReviewSession extends HookConsumerWidget
    with WrongAnswerReviewState, WrongAnswerReviewEvent {
  const _ReviewSession({super.key, required this.item});
  final WrongAnswerEntity item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = useState<int?>(null);
    final optionId = selected.value;
    final submission = reviewSubmission(ref, item.questionId);
    final question = reviewQuestion(item);
    final feedbackError = reviewError(submission.error);
    final checked = optionId != null;
    final correct = question.isCorrectOption(optionId);

    return PopScope(
      canPop: !submission.isLoading,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              QuizToolbar(
                current: 1,
                total: 1,
                onBack: () {
                  if (!submission.isLoading) onBackToNotes(context);
                },
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 32, 16, 24),
                          child: QuizQuestionContent(
                            question: question,
                            format: item.format,
                            selected: optionId,
                            checked: checked,
                            onSelect: (optionId) {
                              if (selected.value == null) {
                                selected.value = optionId;
                              }
                            },
                          ),
                        ),
                      ),
                      if (checked)
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: constraints.maxHeight * 0.62,
                          ),
                          child: BaseBottomNavigationBar.vertical(
                            blurred: false,
                            primary: BottomNavigationAction(
                              label: submission.isLoading
                                  ? '결과 저장 중...'
                                  : submission.hasError
                                  ? '오답노트로 돌아가기'
                                  : '복습 완료',
                              onPressed: submission.isLoading
                                  ? null
                                  : () => onFinishReview(ref, item, optionId),
                            ),
                            header: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (!correct) ...[
                                  QuizFeedback(question: question),
                                  const SizedBox(height: 24),
                                ],
                                if (feedbackError != null) ...[
                                  Text(
                                    feedbackError,
                                    style: AppTextStyle.reqular(
                                      14,
                                      21,
                                    ).copyWith(color: AppColor.danger),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
