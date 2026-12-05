import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_difficulty.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_form_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';

mixin class QuizUploadEvent {
  /// PDF 파일을 선택하고 바이트와 파일명을 상태에 저장
  Future<void> onSelectPdf(WidgetRef ref) async {
    final context = ref.context;
    final form = ref.read(quizUploadFormProvider);
    if (form.selectingFile || form.openingProgress) return;

    final notifier = ref.read(quizUploadFormProvider.notifier);
    notifier.setSelectingFile(selecting: true);
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['pdf'],
      );
      if (!context.mounted || files.isEmpty) return;

      final file = files.first;
      final bytes = await file.readAsBytes();
      if (!context.mounted) return;
      if (bytes.isEmpty) {
        throw const FormatException('빈 PDF입니다.');
      }
      notifier.setSelectedPdf((bytes: bytes, fileName: file.name));
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PDF 파일을 선택하거나 읽는 중 오류가 발생했습니다.')),
        );
      }
    } finally {
      if (context.mounted) notifier.setSelectingFile(selecting: false);
    }
  }

  /// 선택한 문제 유형을 반영
  void onFormatSelected(WidgetRef ref, QuizFormat format) =>
      ref.read(quizUploadFormProvider.notifier).setFormat(format);

  /// 선택한 문제 난이도를 반영
  void onDifficultySelected(WidgetRef ref, QuizDifficulty difficulty) =>
      ref.read(quizUploadFormProvider.notifier).setDifficulty(difficulty);

  /// 선택한 문제 수를 반영
  void onQuestionCountSelected(WidgetRef ref, int count) =>
      ref.read(quizUploadFormProvider.notifier).setQuestionCount(count);

  /// 선택한 출제 페이지 범위를 반영
  void onPagesConfirmed(WidgetRef ref, Set<int>? pages) =>
      ref.read(quizUploadFormProvider.notifier).setPages(pages);

  /// 폼의 설정을 진행 페이지에 전달하고 이동이 끝날 때까지 중복 탭을 막는다.
  Future<void> onUpload(
    WidgetRef ref,
    QuizGenerationOptionsEntity options,
  ) async {
    final context = ref.context;
    final form = ref.read(quizUploadFormProvider);
    if (form.selectingFile || form.openingProgress) return;

    final argument = ref.read(quizUploadRouteArgProvider);
    final notifier = ref.read(quizUploadFormProvider.notifier);
    notifier.setOpeningProgress(opening: true);
    try {
      // PDF 범위와 문제 수는 API 지원 전까지 폼에 보관한다.
      await QuizGenerationRoute(
        $extra: QuizGenerationRouteArg(
          source: argument,
          request: (
            pdf: form.selectedPdf,
            materialId: null,
            resumeJobId: null,
            options: options,
          ),
        ),
      ).push<void>(context);
    } finally {
      if (context.mounted) notifier.setOpeningProgress(opening: false);
    }
  }
}
