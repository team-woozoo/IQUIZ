import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_route_arg.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_session_provider.g.dart';

final class QuizSessionData {
  const QuizSessionData({
    this.index = 0,
    this.answers = const {},
    this.openingResult = false,
  });

  final int index;
  final Map<int, int> answers;
  final bool openingResult;

  QuizSessionData copyWith({
    int? index,
    Map<int, int>? answers,
    bool? openingResult,
  }) => QuizSessionData(
    index: index ?? this.index,
    answers: answers ?? this.answers,
    openingResult: openingResult ?? this.openingResult,
  );
}

@Riverpod(dependencies: [quizRouteArg])
class QuizSession extends _$QuizSession {
  @override
  QuizSessionData build() {
    ref.watch(quizRouteArgProvider);
    return const QuizSessionData();
  }

  void selectOption(int questionId, int optionId) {
    if (state.answers.containsKey(questionId)) return;
    state = state.copyWith(answers: {...state.answers, questionId: optionId});
  }

  void previous() {
    if (state.index > 0) state = state.copyWith(index: state.index - 1);
  }

  void next() => state = state.copyWith(index: state.index + 1);

  void reset() => state = const QuizSessionData();

  void setOpeningResult({required bool opening}) =>
      state = state.copyWith(openingResult: opening);
}
