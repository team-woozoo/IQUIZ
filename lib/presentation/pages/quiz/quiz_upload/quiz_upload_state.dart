import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_difficulty.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

typedef QuizUploadFormState = ({
  ValueNotifier<bool> selectingFile,
  ValueNotifier<QuizDifficulty?> difficulty,
  ValueNotifier<QuizFormat?> format,
  ValueNotifier<int?> questionCount,
  ValueNotifier<Set<int>?> pages,
  ValueNotifier<SelectedQuizPdf?> selectedPdf,
  ValueNotifier<bool> openingProgress,
});

extension QuizUploadFormOptions on QuizUploadFormState {
  QuizGenerationOptionsEntity? optionsFor(QuizUploadSource source) {
    final selectedFormat = format.value;
    final selectedDifficulty = difficulty.value;
    if (selectingFile.value ||
        openingProgress.value ||
        selectedFormat == null ||
        selectedDifficulty == null) {
      return null;
    }
    if (source == QuizUploadSource.pdf &&
        (selectedPdf.value == null || questionCount.value == null)) {
      return null;
    }
    return QuizGenerationOptionsEntity(
      format: selectedFormat,
      difficulty: selectedDifficulty,
    );
  }
}

mixin class QuizUploadState {
  static const defaultDifficulty = QuizDifficulty.normal;
  static const defaultFormat = QuizFormat.multipleChoice;

  QuizUploadRouteArg routeArg(WidgetRef ref) =>
      ref.watch(quizUploadRouteArgProvider);

  /// 설정 화면을 오가는 동안 업로드 폼을 유지
  QuizUploadFormState useUploadState(QuizUploadSource source) => (
    selectingFile: useState(false),
    difficulty: useState(
      source == QuizUploadSource.pdf ? null : defaultDifficulty,
    ),
    format: useState(source == QuizUploadSource.pdf ? null : defaultFormat),
    questionCount: useState<int?>(null),
    pages: useState<Set<int>?>(null),
    selectedPdf: useState<SelectedQuizPdf?>(null),
    openingProgress: useState(false),
  );
}
