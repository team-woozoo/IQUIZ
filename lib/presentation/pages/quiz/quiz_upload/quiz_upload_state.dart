import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_generation_options_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_form_provider.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';

mixin class QuizUploadState {
  /// 현재 업로드 화면에 주입된 생성 대상 인자를 구독
  QuizUploadRouteArg routeArg(WidgetRef ref) =>
      ref.watch(quizUploadRouteArgProvider);

  /// 현재 업로드 화면의 폼 상태를 구독
  QuizUploadFormData uploadForm(WidgetRef ref) =>
      ref.watch(quizUploadFormProvider);

  /// 하단 액션 바 표시 여부 (생성 대상에 필요한 모든 설정이 선택되었는지 반환)
  bool isBottomActionVisible(WidgetRef ref) {
    final source = routeArg(ref).source;
    final form = uploadForm(ref);
    return form.format != null &&
        form.difficulty != null &&
        (source != QuizUploadSource.pdf ||
            (form.selectedPdf != null && form.questionCount != null));
  }

  /// 현재 폼에서 문제 생성에 사용할 옵션을 반환. 미완료·진행 중이면 null
  QuizGenerationOptionsEntity? uploadOptions(WidgetRef ref) {
    final form = uploadForm(ref);
    if (form.selectingFile ||
        form.openingProgress ||
        !isBottomActionVisible(ref)) {
      return null;
    }
    return QuizGenerationOptionsEntity(
      format: form.format!,
      difficulty: form.difficulty!,
    );
  }
}
