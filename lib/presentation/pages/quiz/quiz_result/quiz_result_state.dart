import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/learning_profile/repositories/enums/cognitive_type.enum.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_question_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_result/providers/quiz_concept_result.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_result/providers/quiz_result_route_arg.dart';

mixin class QuizResultState {
  /// 현재 결과 화면에 주입된 퀴즈·채점 결과·제출 답안을 구독
  /// 결과 정보가 없으면 null을 반환
  QuizResultRouteArg? resultData(WidgetRef ref) =>
      ref.watch(quizResultRouteArgProvider);

  /// 현재 결과의 문제를 개념별로 묶어 문항 수·근거 페이지·오답·미응답 수를 집계
  /// 개념 이름이 비면 기타 개념으로 분류하고 오답 수 내림차순·첫 근거 페이지 오름차순으로 정렬
  List<QuizConceptResult> conceptResults(WidgetRef ref) {
    final data = resultData(ref)!;
    final correct = {
      for (final result in data.submission.results)
        result.questionId: result.correct,
    };
    final answered = data.answers.map((answer) => answer.questionId).toSet();
    final grouped = <String, List<QuizQuestionEntity>>{};
    for (final question in data.quiz.questions) {
      final name = question.conceptName.trim();
      grouped
          .putIfAbsent(name.isEmpty ? '기타 개념' : name, () => [])
          .add(question);
    }
    final result = [
      for (final entry in grouped.entries)
        QuizConceptResult(
          name: entry.key,
          questionCount: entry.value.length,
          pages: {
            for (final question in entry.value)
              if (question.sourcePageNo != null) question.sourcePageNo!,
          }.toList()..sort(),
          wrong: entry.value
              .where(
                (question) =>
                    answered.contains(question.questionId) &&
                    correct[question.questionId] != true,
              )
              .length,
          unchecked: entry.value
              .where((question) => !answered.contains(question.questionId))
              .length,
        ),
    ];
    result.sort((a, b) {
      final wrongOrder = b.wrong.compareTo(a.wrong);
      if (wrongOrder != 0) return wrongOrder;
      return (a.pages.firstOrNull ?? 0).compareTo(b.pages.firstOrNull ?? 0);
    });
    return result;
  }

  /// 현재 결과의 오답을 인지 유형별로 집계해 복습 안내의 제목과 본문을 생성
  /// 오답이 없으면 완료 안내를, 인지 유형 정보가 없으면 일반 복습 안내를 반환
  ({String title, String message}) insight(WidgetRef ref) {
    final data = resultData(ref)!;
    final wrong = data.submission.results
        .where((result) => !result.correct)
        .map((result) => result.questionId)
        .toSet();
    if (wrong.isEmpty) {
      return (title: '모든 문제를 정확히 풀었어요', message: '잘 이해한 내용을 다른 문제에도 적용해 보세요.');
    }
    final counts = <CognitiveType, int>{};
    for (final question in data.quiz.questions) {
      final type = question.cognitiveType;
      if (type != null && wrong.contains(question.questionId)) {
        counts.update(type, (count) => count + 1, ifAbsent: () => 1);
      }
    }
    if (counts.isEmpty) {
      return (
        title: '틀린 개념을 다시 확인해 보세요',
        message: '문제의 해설과 PDF 근거를 살펴보며 복습해 보세요.',
      );
    }
    final entries = counts.entries.toList()
      ..sort(
        (a, b) => b.value != a.value
            ? b.value.compareTo(a.value)
            : a.key.index.compareTo(b.key.index),
      );
    return switch (entries.first.key) {
      CognitiveType.remember => (
        title: '기억 문제를 많이 틀렸어요',
        message: '핵심 용어와 개념을 다시 떠올리는 연습을 해보세요',
      ),
      CognitiveType.understand => (
        title: '이해 문제를 많이 틀렸어요',
        message: '배운 개념을 자신의 말로 설명해 보세요',
      ),
      CognitiveType.apply => (
        title: '응용 문제를 많이 틀렸어요',
        message: '배운 내용을 실제 상황에 대입해 보는 연습을 해보세요',
      ),
      CognitiveType.analyze => (
        title: '분석 문제를 많이 틀렸어요',
        message: '개념 사이의 차이와 관계를 비교해 보세요',
      ),
      CognitiveType.evaluate => (
        title: '평가 문제를 많이 틀렸어요',
        message: '판단의 근거와 기준을 함께 살펴보세요',
      ),
    };
  }
}
