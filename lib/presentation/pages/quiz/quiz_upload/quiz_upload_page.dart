import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_difficulty.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_generation_status.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/providers/quiz_upload_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/quiz_upload_event.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/quiz_upload_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_upload/services/quiz_pdf_preview.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_toolbar.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:iquiz/presentation/widgets/button/base_bottom_navigation_bar.dart';
import 'package:lottie/lottie.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'widgets/quiz_generation_checklist.p.dart';
part 'widgets/quiz_generation_complete.p.dart';
part 'widgets/quiz_generation_header.p.dart';
part 'widgets/quiz_generation_options.p.dart';
part 'widgets/quiz_generation_progress.p.dart';
part 'widgets/quiz_generation_step.p.dart';
part 'widgets/quiz_option_selector.p.dart';
part 'widgets/quiz_scope_selector.p.dart';
part 'widgets/quiz_upload_actions.p.dart';
part 'widgets/scaffold.p.dart';

/// PDF, 기존 학습 자료 또는 약점 개념에서 퀴즈를 생성하는 페이지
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
  bool get setBotomSafeArea => false;

  @override
  Color get systemNavigationBarColor => AppColor.lightTransparent;

  @override
  bool get systemNavigationBarContrastEnforced => false;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) =>
      const _QuizUploadScaffold();
}
