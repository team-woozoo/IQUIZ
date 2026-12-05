import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/quiz_upload_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

mixin class QuizUploadEvent {
  /// PDF 파일을 선택하고 바이트와 파일명을 [form]에 저장
  Future<void> onSelectPdf(
    BuildContext context,
    QuizUploadFormState form,
  ) async {
    if (form.selectingFile.value || form.openingProgress.value) {
      return;
    }
    form.selectingFile.value = true;

    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      if (!context.mounted || files.isEmpty) {
        return;
      }
      final file = files.first;
      final bytes = await file.readAsBytes();
      if (!context.mounted) {
        return;
      }
      if (bytes.isEmpty) {
        throw const FormatException('빈 PDF입니다.');
      }
      form.selectedPdf.value = (bytes: bytes, fileName: file.name);
      form.pages.value = null;
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PDF 파일을 선택하거나 읽는 중 오류가 발생했습니다.')),
        );
      }
    } finally {
      if (context.mounted) {
        form.selectingFile.value = false;
      }
    }
  }

  /// 폼의 설정을 진행 페이지에 전달하고 이동이 끝날 때까지 중복 탭을 막는다.
  Future<void> onUpload(
    BuildContext context,
    QuizUploadFormState form,
    QuizUploadRouteArg argument,
  ) async {
    final options = form.optionsFor(argument.source);
    if (options == null) return;
    form.openingProgress.value = true;
    try {
      // PDF 범위와 문제 수는 API 지원 전까지 폼에 보관한다.
      await QuizGenerationRoute(
        $extra: QuizGenerationRouteArg(
          source: argument,
          request: (
            pdf: form.selectedPdf.value,
            materialId: null,
            resumeJobId: null,
            options: options,
          ),
        ),
      ).push<void>(context);
    } finally {
      if (context.mounted) form.openingProgress.value = false;
    }
  }
}
