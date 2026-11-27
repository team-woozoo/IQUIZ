import 'package:dio/dio.dart';
import 'package:iquiz/core/exception/custom_exception.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_generation_status.enum.dart';

final class QuizGenerationState {
  /// 퀴즈 생성과 재시도에 필요한 자료·작업 ID 및 진행 상태를 저장
  /// 진행 상태를 생략하면 아직 요청하지 않은 대기 상태로 생성
  const QuizGenerationState({
    this.status = QuizGenerationStatus.idle,
    this.initialStatus = QuizGenerationStatus.uploading,
    this.failedAt,
    this.materialId,
    this.jobId,
    this.retryJobId,
    this.quizId,
    this.error,
  });

  factory QuizGenerationState.starting({
    int? materialId,
    int? conceptId,
    int? jobId,
  }) {
    final status = switch ((jobId, materialId, conceptId)) {
      (int(), _, _) => QuizGenerationStatus.pending,
      (null, null, null) => QuizGenerationStatus.uploading,
      _ => QuizGenerationStatus.requesting,
    };
    return QuizGenerationState(
      status: status,
      initialStatus: status,
      materialId: materialId,
      jobId: jobId,
    );
  }

  final QuizGenerationStatus status;
  final QuizGenerationStatus initialStatus;
  final QuizGenerationStatus? failedAt;
  final int? materialId;
  final int? jobId;
  final int? retryJobId;
  final int? quizId;
  final Exception? error;

  bool get isDuplicateUpload => error is MaterialAlreadyExistsException;

  String get retryLabel => switch ((isDuplicateUpload, retryJobId)) {
    (true, _) => '내 자료 보기',
    (_, int()) => '진행 상태 다시 확인하기',
    _ => '문제 다시 생성하기',
  };

  /// 현재 생성 상태에 따라 화면 상단에 표시할 제목을 반환
  String get title => switch (status) {
    QuizGenerationStatus.idle => '어떤 퀴즈를 만들까요?',
    QuizGenerationStatus.uploading => '학습 자료를 업로드하고 있어요',
    QuizGenerationStatus.requesting => '퀴즈 생성을 요청하고 있어요',
    QuizGenerationStatus.pending => '퀴즈 생성 순서를 기다리고 있어요',
    QuizGenerationStatus.processing => '퀴즈를 만들고 있어요',
    QuizGenerationStatus.done => '퀴즈가 준비됐어요!',
    QuizGenerationStatus.failed =>
      failedAt == QuizGenerationStatus.pending
          ? '진행 상태를 확인하지 못했어요'
          : '요청하신 문제를\n생성하지 못했어요',
  };

  /// 현재 생성 상태의 상세 안내를 반환
  /// 실패 시 서버 상세 오류 또는 통신 오류에 맞는 안내 문구를 선택
  String get message => switch (status) {
    QuizGenerationStatus.idle => '난이도와 문제 유형을 고른 뒤 PDF를 업로드해 주세요.',
    QuizGenerationStatus.uploading => 'PDF를 업로드하고 학습 자료를 준비하고 있어요.',
    QuizGenerationStatus.requesting => '선택하신 설정으로 퀴즈 생성을 요청하고 있어요.',
    QuizGenerationStatus.pending => '생성 요청이 접수됐어요. 잠시만 기다려 주세요.',
    QuizGenerationStatus.processing => '자료를 바탕으로 문제와 해설을 만들고 있어요.',
    QuizGenerationStatus.done => '퀴즈 풀기 버튼을 눌러 문제를 풀어 보세요.',
    QuizGenerationStatus.failed => switch (error) {
      CustomException(:final detail) => detail,
      DioException(
        type: DioExceptionType.connectionTimeout ||
            DioExceptionType.receiveTimeout ||
            DioExceptionType.sendTimeout ||
            DioExceptionType.connectionError,
      ) =>
        '네트워크 연결을 확인하고 다시 시도해 주세요.',
      _ when retryJobId != null => '잠시 후 진행 상태를 다시 확인해 주세요.',
      _ => '퀴즈 생성에 실패했습니다. 다시 시도해 주세요.',
    },
  };

  /// 현재 생성 상태에 따라 PDF 선택·업로드 버튼에 표시할 문구를 반환
  String get buttonLabel => switch (status) {
    QuizGenerationStatus.idle => 'PDF 선택 후 업로드',
    QuizGenerationStatus.uploading => 'PDF 업로드 중...',
    QuizGenerationStatus.requesting => '퀴즈 생성 요청 중...',
    QuizGenerationStatus.pending => '퀴즈 생성 대기 중...',
    QuizGenerationStatus.processing => '퀴즈 생성 중...',
    QuizGenerationStatus.done => '다른 PDF로 퀴즈 만들기',
    QuizGenerationStatus.failed => 'PDF 다시 선택하기',
  };

  /// 업로드·생성 요청·생성 대기·문제 생성 중 상태인지 반환
  bool get isBusy => status.isBusy;
}
