import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/features/learning_profile/repositories/enums/cognitive_type.enum.dart';
import 'package:iquiz/features/quiz/repositories/entities/quiz_entity.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/providers/quiz_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/quiz_play_event.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_play/quiz_play_state.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_question_content.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_toolbar.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:iquiz/presentation/widgets/button/base_bottom_navigation_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'widgets/quiz_session.p.dart';
part 'widgets/quiz_cognitive_badge.p.dart';
part 'widgets/quiz_load_message.p.dart';
part 'widgets/quiz_question_header.p.dart';

class QuizPlayPage extends BasePage with QuizPlayState, QuizPlayEvent {
  const QuizPlayPage({super.key, required this.quizId, this.title});
  final int quizId;
  final String? title;

  @override
  bool get setBottomSafeArea => false;

  @override
  Color get systemNavigationBarColor => AppColor.lightTransparent;

  @override
  bool get systemNavigationBarContrastEnforced => false;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) => quizAsync(ref).when(
    loading: () =>
        _statusFrame(context, const Center(child: CircularProgressIndicator())),
    error: (error, _) => _statusFrame(
      context,
      _QuizLoadMessage(
        message: quizLoadError(error),
        onRetry: () => onRetry(ref),
      ),
    ),
    data: (quiz) => quiz.questions.isEmpty
        ? _statusFrame(
            context,
            _QuizLoadMessage(
              message: '아직 풀 수 있는 문제가 없습니다.',
              onRetry: () => onRetry(ref),
            ),
          )
        : _QuizSession(key: ValueKey(quiz.quizId), quiz: quiz, title: title),
  );

  Widget _statusFrame(BuildContext context, Widget child) => Column(
    children: [
      QuizToolbar(onBack: () => onBackTapped(context)),
      Expanded(child: child),
    ],
  );

  @override
  Override get argProviderOverrides =>
      quizRouteArgProvider.overrideWithValue(quizId);
}
