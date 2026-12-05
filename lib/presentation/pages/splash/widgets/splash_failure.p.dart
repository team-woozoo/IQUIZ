part of '../splash_page.dart';

class _SplashFailure extends ConsumerWidget with SplashState {
  const _SplashFailure({required this.onRetry, required this.onSignInAgain});

  final VoidCallback onRetry;
  final VoidCallback onSignInAgain;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(initializationFailureMessage(ref), textAlign: TextAlign.center),
          const SizedBox(height: 20),
          FilledButton(onPressed: onRetry, child: const Text('다시 시도')),
          TextButton(onPressed: onSignInAgain, child: const Text('다시 로그인')),
        ],
      ),
    ),
  );
}
