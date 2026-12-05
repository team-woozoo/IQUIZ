import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/core/services/app_size.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_difficulty.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_navigation.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/quiz_upload_event.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/quiz_upload_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/services/quiz_pdf_preview.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload_source.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_toolbar.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_upload_actions.dart';
import 'package:iquiz/presentation/widgets/app_modal_bottom_sheet.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'widgets/quiz_generation_header.p.dart';
part 'widgets/quiz_generation_options.p.dart';
part 'widgets/quiz_question_count_selector.p.dart';
part 'widgets/quiz_option_selector.p.dart';
part 'widgets/quiz_scope_selector.p.dart';
part 'widgets/scaffold.p.dart';

/// PDF, 기존 학습 자료 또는 약점 개념에서 퀴즈 생성 옵션을 설정하는 페이지
class QuizUploadPage extends BasePage {
  const QuizUploadPage({
    super.key,
    this.materialId,
    this.materialTitle,
    this.conceptId,
    this.conceptName,
  });

  final int? materialId;
  final String? materialTitle;
  final int? conceptId;
  final String? conceptName;

  @override
  Override get argProviderOverrides =>
      quizUploadRouteArgProvider.overrideWithValue((
        materialId: materialId,
        materialTitle: materialTitle,
        conceptId: conceptId,
        conceptName: conceptName,
      ));

  @override
  bool get setBottomSafeArea => false;

  @override
  bool get resizeToAvoidBottomInset => false;

  @override
  Color get systemNavigationBarColor => AppColor.lightTransparent;

  @override
  bool get systemNavigationBarContrastEnforced => false;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) =>
      const _QuizUploadScaffold();
}
