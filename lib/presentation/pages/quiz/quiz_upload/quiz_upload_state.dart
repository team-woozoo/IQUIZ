import 'dart:typed_data';

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_difficulty.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_generation_status.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_process.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';

typedef SelectedQuizPdf = ({
  Uint8List bytes,
  String fileName,
  DateTime selectedAt,
});

typedef QuizUploadRequest = ({
  SelectedQuizPdf? pdf,
  int? materialId,
  int? resumeJobId,
  QuizGenerationOptionsEntity options,
});

typedef QuizUploadFormState = ({
  ValueNotifier<bool> selectingFile,
  ValueNotifier<QuizDifficulty> difficulty,
  ValueNotifier<QuizFormat> format,
  ValueNotifier<Set<int>?> pages,
  ValueNotifier<SelectedQuizPdf?> selectedPdf,
  ValueNotifier<QuizUploadRequest?> request,
});

mixin class QuizUploadState {
  static const defaultDifficulty = QuizDifficulty.normal;
  static const defaultFormat = QuizFormat.multipleChoice;
  static const defaultQuestionCount = 10;

  QuizUploadRouteArg routeArg(WidgetRef ref) =>
      ref.watch(quizUploadRouteArgProvider);

  /// 설정 화면을 오가는 동안 업로드 폼을 유지
  QuizUploadFormState useUploadState() => (
    selectingFile: useState(false),
    difficulty: useState(defaultDifficulty),
    format: useState(defaultFormat),
    pages: useState<Set<int>?>(null),
    selectedPdf: useState<SelectedQuizPdf?>(null),
    request: useState<QuizUploadRequest?>(null),
  );

  /// 생성 요청이 시작되면 진행 상태를 구독
  QuizGenerationState generationState(
    WidgetRef ref,
    QuizUploadRequest? request,
    QuizUploadRouteArg argument,
  ) {
    if (request == null) {
      return const QuizGenerationState();
    }
    final materialId = request.materialId ?? argument.materialId;
    final initial = QuizGenerationState.starting(
      materialId: materialId,
      conceptId: argument.conceptId,
      jobId: request.resumeJobId,
    );
    final process = ref.watch(
      quizUploadProcessProvider(
        fileBytes: request.pdf?.bytes,
        fileName: request.pdf?.fileName,
        materialId: materialId,
        conceptId: argument.conceptId,
        resumeJobId: request.resumeJobId,
        title: argument.title,
        options: request.options,
      ),
    );
    return process.when(
      data: (value) => value,
      loading: () => initial,
      error: (error, _) => QuizGenerationState(
        status: QuizGenerationStatus.failed,
        initialStatus: initial.status,
        failedAt: initial.status,
        materialId: materialId,
        jobId: request.resumeJobId,
        retryJobId: request.resumeJobId,
        error: error is Exception ? error : Exception(error.toString()),
      ),
    );
  }
}
