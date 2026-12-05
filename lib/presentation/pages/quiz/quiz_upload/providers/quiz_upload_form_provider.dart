import 'package:iquiz/features/quiz/repositories/enums/quiz_difficulty.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quiz_upload_form_provider.g.dart';

const _unset = Object();

final class QuizUploadFormData {
  const QuizUploadFormData({
    this.selectingFile = false,
    this.difficulty,
    this.format,
    this.questionCount,
    this.pages,
    this.selectedPdf,
    this.openingProgress = false,
  });

  final bool selectingFile;
  final QuizDifficulty? difficulty;
  final QuizFormat? format;
  final int? questionCount;
  final Set<int>? pages;
  final SelectedQuizPdf? selectedPdf;
  final bool openingProgress;

  QuizUploadFormData copyWith({
    bool? selectingFile,
    Object? difficulty = _unset,
    Object? format = _unset,
    Object? questionCount = _unset,
    Object? pages = _unset,
    Object? selectedPdf = _unset,
    bool? openingProgress,
  }) => QuizUploadFormData(
    selectingFile: selectingFile ?? this.selectingFile,
    difficulty: identical(difficulty, _unset)
        ? this.difficulty
        : difficulty as QuizDifficulty?,
    format: identical(format, _unset) ? this.format : format as QuizFormat?,
    questionCount: identical(questionCount, _unset)
        ? this.questionCount
        : questionCount as int?,
    pages: identical(pages, _unset) ? this.pages : pages as Set<int>?,
    selectedPdf: identical(selectedPdf, _unset)
        ? this.selectedPdf
        : selectedPdf as SelectedQuizPdf?,
    openingProgress: openingProgress ?? this.openingProgress,
  );
}

@Riverpod(dependencies: [quizUploadRouteArg])
class QuizUploadForm extends _$QuizUploadForm {
  static const defaultDifficulty = QuizDifficulty.normal;
  static const defaultFormat = QuizFormat.multipleChoice;

  @override
  QuizUploadFormData build() {
    final source = ref.watch(quizUploadRouteArgProvider).source;
    return QuizUploadFormData(
      difficulty: source == QuizUploadSource.pdf ? null : defaultDifficulty,
      format: source == QuizUploadSource.pdf ? null : defaultFormat,
    );
  }

  void setSelectingFile({required bool selecting}) =>
      state = state.copyWith(selectingFile: selecting);

  void setSelectedPdf(SelectedQuizPdf pdf) =>
      state = state.copyWith(selectedPdf: pdf, pages: null);

  void setFormat(QuizFormat format) => state = state.copyWith(format: format);

  void setDifficulty(QuizDifficulty difficulty) =>
      state = state.copyWith(difficulty: difficulty);

  void setQuestionCount(int count) =>
      state = state.copyWith(questionCount: count);

  void setPages(Set<int>? pages) => state = state.copyWith(pages: pages);

  void setOpeningProgress({required bool opening}) =>
      state = state.copyWith(openingProgress: opening);
}
