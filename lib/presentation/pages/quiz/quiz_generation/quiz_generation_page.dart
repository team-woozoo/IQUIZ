import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/style/app_text_style.dart';
import 'package:iquiz/core/constants/app_color.dart';
import 'package:iquiz/core/services/app_size.dart';
import 'package:iquiz/features/quiz/repositories/enums/quiz_generation_status.enum.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_route_arg.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/providers/quiz_generation_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/quiz_generation_event.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_generation/quiz_generation_page_state.dart';
import 'package:iquiz/presentation/pages/quiz/quiz_navigation.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_toolbar.dart';
import 'package:iquiz/presentation/pages/quiz/widgets/quiz_upload_actions.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:lottie/lottie.dart';

part 'widgets/quiz_generation_checklist.p.dart';
part 'widgets/quiz_generation_complete.p.dart';
part 'widgets/quiz_generation_progress.p.dart';
part 'widgets/quiz_generation_step.p.dart';

/// 업로드와 문제 생성 진행 상태를 표시하는 페이지.
class QuizGenerationPage extends BasePage
    with QuizGenerationPageState, QuizGenerationEvent {
  const QuizGenerationPage({super.key, required this.arguments});

  final QuizGenerationRouteArg arguments;

  @override
  bool get setBottomSafeArea => false;

  @override
  Color get systemNavigationBarColor => AppColor.lightTransparent;

  @override
  bool get systemNavigationBarContrastEnforced => false;

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) {
    final activeRequest = useState(arguments.request);
    final request = activeRequest.value;
    final source = arguments.source;
    final generation = generationState(ref, request, source);
    final quizId = generation.quizId;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Column(
          children: [
            QuizToolbar(onBack: () => onQuizUploadBackTapped(context)),
            Expanded(
              child: _QuizGenerationProgress(
                key: ObjectKey(request),
                generation: generation,
                onRetry: () =>
                    onRetryTapped(context, activeRequest, request, generation),
                onPlay: quizId == null
                    ? null
                    : () => onPlayTapped(context, quizId, source),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
