import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/core/exception/custom_exception.dart';
import 'package:iquiz/features/quiz/repositories/entities/wrong_answer_entity.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_format.enum.dart';
import 'package:iquiz/presentation/pages/wrong_answers/wrong_answers_event.dart';
import 'package:iquiz/presentation/pages/wrong_answers/wrong_answers_state.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';

part 'widgets/wrong_answers_app_bar.p.dart';
part 'widgets/wrong_answer_filters.p.dart';
part 'widgets/wrong_answer_list.p.dart';
part 'widgets/wrong_answer_tile.p.dart';

class WrongAnswersPage extends BasePage {
  const WrongAnswersPage({super.key});

  @override
  bool get wrapWithSafeArea => false;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: const Column(
        children: [
          _WrongAnswersAppBar(),
          SizedBox(height: 8),
          _WrongAnswerFilters(),
          SizedBox(height: 16),
          Expanded(child: _WrongAnswerList()),
        ],
      ),
    ),
  );
}
