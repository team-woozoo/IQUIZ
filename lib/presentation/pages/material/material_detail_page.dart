import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/core/helper/pdf_page_extension.dart';
import 'package:iquiz/core/services/app_size.dart';
import 'package:iquiz/features/quiz/repositories/entities/material_concept_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_summary_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/study_material_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/material_concept_state.enum.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/presentation/pages/material/material_detail_event.dart';
import 'package:iquiz/presentation/pages/material/material_detail_state.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_score_summary.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:iquiz/presentation/widgets/button/base_bottom_navigation_bar.dart';

part 'widgets/material_detail_scaffold.p.dart';
part 'widgets/material_detail_toolbar.p.dart';
part 'widgets/material_detail_tabs.p.dart';
part 'widgets/material_summary.p.dart';
part 'widgets/material_concept_list.p.dart';
part 'widgets/material_history_list.p.dart';
part 'widgets/material_message.p.dart';
part 'widgets/material_play_action.p.dart';
part 'widgets/material_quiz_selection_sheet.p.dart';

class MaterialDetailPage extends BasePage with MaterialDetailEvent {
  const MaterialDetailPage({super.key, required this.materialId});

  final int materialId;

  @override
  bool get setBottomSafeArea => false;

  @override
  Color get systemNavigationBarColor => AppColor.lightTransparent;

  @override
  bool get systemNavigationBarContrastEnforced => false;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) =>
      _MaterialDetailScaffold(materialId: materialId);

  @override
  void onResumed(WidgetRef ref) => onResumeRefresh(ref, materialId);
}
