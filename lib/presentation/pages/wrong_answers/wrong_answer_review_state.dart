import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/core/exception/custom_exception.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_question_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_submission_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/wrong_answer_entity.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/my_wrong_answers_provider.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/wrong_answer_review_provider.dart';

mixin class WrongAnswerReviewState {
  AsyncValue<List<WrongAnswerEntity>> reviewItems(WidgetRef ref) =>
      ref.watch(myWrongAnswersProvider);

  WrongAnswerEntity? findReviewItem(
    List<WrongAnswerEntity> items,
    int questionId,
  ) => items.where((item) => item.questionId == questionId).firstOrNull;

  AsyncValue<QuizSubmissionEntity?> reviewSubmission(
    WidgetRef ref,
    int questionId,
  ) => ref.watch(wrongAnswerReviewProvider(questionId));

  QuizQuestionEntity reviewQuestion(WrongAnswerEntity item) =>
      QuizQuestionEntity(
        questionId: item.questionId,
        content: item.content,
        conceptName: item.conceptName,
        cognitiveType: item.cognitiveType,
        explanation: item.explanation,
        sourceQuote: item.sourceQuote,
        sourcePageNo: item.sourcePageNo,
        totalPageCount: item.totalPageCount,
        options: item.options,
      );

  String? reviewError(Object? error) => switch (error) {
    null => null,
    CustomException(:final detail) => detail,
    _ => '저장 결과를 확인하지 못했어요. 목록으로 돌아가 새로고침해 주세요.',
  };
}
