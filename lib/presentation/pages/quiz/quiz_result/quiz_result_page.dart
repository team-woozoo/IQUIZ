import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/core/helper/pdf_page_extension.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_result/providers/quiz_result_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_result/quiz_result_event.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_result/quiz_result_state.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_score_summary.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_toolbar.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:iquiz/presentation/widgets/button/base_bottom_navigation_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'widgets/quiz_result_header.p.dart';
part 'widgets/quiz_result_missing.p.dart';
part 'widgets/quiz_result_summary.p.dart';
part 'widgets/quiz_result_questions.p.dart';
part 'widgets/quiz_result_actions.p.dart';

class QuizResultPage extends BasePage with QuizResultState, QuizResultEvent {
  const QuizResultPage({super.key, required this.quizId, this.result});
  final int quizId;
  final QuizResultRouteArg? result;

  @override
  Override get argProviderOverrides => quizResultRouteArgProvider
      .overrideWithValue(result?.quiz.quizId == quizId ? result : null);

  @override
  PreferredSizeWidget buildAppBar(BuildContext context, WidgetRef ref) =>
      QuizToolbar(onBack: () => onBackTapped(context));

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) {
    if (resultData(ref) == null) return _QuizResultMissing(quizId: quizId);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: LayoutBuilder(
          builder: (context, constraints) => Column(
            children: [
              const Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _QuizResultHeader(),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 31),
                        child: _QuizResultSummary(),
                      ),
                      _QuizResultQuestions(),
                      SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: constraints.maxHeight * 0.62,
                ),
                child: const _QuizResultActions(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
