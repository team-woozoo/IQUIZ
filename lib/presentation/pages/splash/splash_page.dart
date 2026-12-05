import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/presentation/pages/splash/splash_event.dart';
import 'package:iquiz/presentation/pages/splash/splash_state.dart';
import 'package:iquiz/presentation/widgets/base_page.dart';
import 'package:lottie/lottie.dart';

part 'widgets/splash_animation.p.dart';
part 'widgets/splash_failure.p.dart';

class SplashPage extends BasePage with SplashState, SplashEvent {
  const SplashPage({super.key});

  @override
  void onReady(WidgetRef ref) => unawaited(routePage(ref));

  @override
  Widget buildPage(BuildContext context, WidgetRef ref) {
    final showFailure = showInitializationFailure(ref);
    final controller = useAnimationController(
      // 접근성 설정으로 재생 시간이 단축돼도 최소 노출 시간을 유지
      animationBehavior: AnimationBehavior.preserve,
    );
    useEffect(() => onAnimationAttached(ref, controller), [controller]);

    // 초기화 실패도 첫 재생이 끝난 뒤 표시
    return showFailure
        ? _SplashFailure(
            onRetry: () => unawaited(routePage(ref)),
            onSignInAgain: () => unawaited(onSignInAgain(ref)),
          )
        : _SplashAnimation(controller: controller);
  }
}
