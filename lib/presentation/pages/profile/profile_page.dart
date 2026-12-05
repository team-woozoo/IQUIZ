import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/features/learning_profile/repositories/entities/cognitive_type_score_entity.dart';
import 'package:iquiz/features/learning_profile/repositories/enums/cognitive_type.enum.dart';
import 'package:iquiz/presentation/pages/home/home_event.dart';
import 'package:iquiz/presentation/pages/profile/profile_event.dart';
import 'package:iquiz/presentation/pages/profile/profile_state.dart';
import 'package:iquiz/presentation/widgets/base_app_bar.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';

part 'widgets/profile_app_bar.p.dart';
part 'widgets/profile_user_header.p.dart';
part 'widgets/profile_learning_analysis.p.dart';
part 'widgets/profile_score_chart.p.dart';
part 'widgets/profile_weak_concepts_sheet.p.dart';

class ProfilePage extends BasePage with ProfileState, ProfileEvent {
  const ProfilePage({super.key});

  @override
  bool get wrapWithSafeArea => false;

  @override
  PreferredSizeWidget buildAppBar(BuildContext context, WidgetRef ref) =>
      const _ProfileAppBar();

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: RefreshIndicator(
        color: AppColor.brandColor,
        onRefresh: () => onRefresh(ref),
        child: ListView(
          key: const PageStorageKey('profile_content'),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          children: const [
            _ProfileUserHeader(),
            SizedBox(height: 12),
            _ProfileLearningAnalysis(),
          ],
        ),
      ),
    ),
  );
}
