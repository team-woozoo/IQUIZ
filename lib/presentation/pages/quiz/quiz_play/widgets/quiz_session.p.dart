part of '../quiz_play_page.dart';

class _QuizSession extends HookConsumerWidget
    with QuizPlayState, QuizPlayEvent {
  const _QuizSession({super.key, required this.quiz, this.title});
  final QuizEntity quiz;
  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = useSessionState();
    final submission = submissionAsync(ref);
    final question = currentQuestion(quiz, session);
    final selectedOptionId = session.answers.value[question.questionId];
    final checked = selectedOptionId != null;
    final cognitiveType = question.cognitiveType;
    final submitting = submission.isLoading || session.openingResult.value;
    final errorMessage = submissionError(submission);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Column(
          children: [
            _QuizQuestionHeader(quiz: quiz, session: session),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => Scaffold(
                  primary: false,
                  extendBody: true,
                  backgroundColor: Colors.transparent,
                  body: SizedBox.expand(
                    child: Builder(
                      builder: (context) => SingleChildScrollView(
                        key: ValueKey(session.index.value),
                        // extendBody가 전달하는 하단 바 높이만큼 스크롤 여백을 확보한다.
                        padding: EdgeInsets.fromLTRB(
                          16,
                          16,
                          16,
                          24 + MediaQuery.paddingOf(context).bottom,
                        ),
                        child: QuizQuestionContent.play(
                          question: question,
                          format: quiz.format,
                          selected: selectedOptionId,
                          checked: checked,
                          conceptTrailing: cognitiveType == null
                              ? null
                              : _QuizCognitiveBadge(
                                  type: cognitiveType,
                                  correct: checked
                                      ? question.isCorrectOption(
                                          selectedOptionId,
                                        )
                                      : null,
                                ),
                          onSelect: (optionId) => onOptionTapped(
                            session,
                            question.questionId,
                            optionId,
                          ),
                        ),
                      ),
                    ),
                  ),
                  bottomNavigationBar: checked
                      ? ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: constraints.maxHeight * 0.62,
                          ),
                          child: BaseBottomNavigationBar.vertical(
                            primary: BottomNavigationAction(
                              label: submitting
                                  ? '결과 저장 중...'
                                  : isLast(quiz, session)
                                  ? '결과 보기'
                                  : '다음 문제',
                              onPressed: submitting
                                  ? null
                                  : () => onNextTapped(
                                      ref,
                                      quiz,
                                      session,
                                      title: title,
                                    ),
                            ),
                            secondary: const BottomNavigationAction(
                              label: '문제 해설',
                              onPressed: null,
                              style: BottomNavigationActionStyle.text,
                            ),
                            header: errorMessage == null
                                ? null
                                : Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: Text(
                                      errorMessage,
                                      style: AppTextStyle.reqular(
                                        14,
                                        21,
                                      ).copyWith(color: AppColor.danger),
                                    ),
                                  ),
                          ),
                        )
                      : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
