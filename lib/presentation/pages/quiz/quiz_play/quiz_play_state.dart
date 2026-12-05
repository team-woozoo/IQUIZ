import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/core/exception/custom_exception.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_question_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_submission_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_detail_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_session_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_submit_provider.dart';

mixin class QuizPlayState {
  /// 현재 화면에 주입된 퀴즈의 데이터·로딩·오류 상태를 구독
  AsyncValue<QuizEntity> quizAsync(WidgetRef ref) =>
      ref.watch(quizDetailProvider);

  /// 현재 퀴즈의 답안 제출 상태와 채점 결과를 구독
  AsyncValue<QuizSubmissionEntity?> submissionAsync(WidgetRef ref) =>
      ref.watch(quizSubmitProvider);

  /// 현재 풀이 중인 문제 위치·선택 답안·결과 이동 상태를 구독
  QuizSessionData quizSession(WidgetRef ref) => ref.watch(quizSessionProvider);

  /// [quiz]에서 현재 위치에 해당하는 문제를 반환
  QuizQuestionEntity currentQuestion(WidgetRef ref, QuizEntity quiz) =>
      quiz.questions[quizSession(ref).index];

  /// 현재 위치가 [quiz]의 마지막 문제인지 반환
  bool isLast(WidgetRef ref, QuizEntity quiz) =>
      quizSession(ref).index == quiz.questions.length - 1;

  /// [error]의 상세 메시지 또는 퀴즈 조회 실패에 대한 기본 안내 문구를 반환
  String quizLoadError(Object error) => switch (error) {
    CustomException(:final detail) => detail,
    FormatException(:final message) => message,
    _ => '퀴즈를 불러오지 못했습니다. 네트워크 연결을 확인하고 다시 시도해 주세요.',
  };

  /// [submission]이 실패 상태이면 상세 오류 또는 기본 제출 실패 문구를 반환
  /// 오류가 없으면 null을 반환
  String? submissionError(AsyncValue<QuizSubmissionEntity?> submission) =>
      submission.hasError
      ? switch (submission.error) {
          CustomException(:final detail) => detail,
          FormatException(:final message) => message,
          _ => '답안을 제출하지 못했습니다. 네트워크 연결을 확인하고 다시 시도해 주세요.',
        }
      : null;
}
