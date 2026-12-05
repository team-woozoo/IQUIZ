part of '../sign_up_page.dart';

class _SignUpActions extends HookConsumerWidget with SignUpState, SignUpEvent {
  const _SignUpActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final busy = isBusy(ref);
    final nickname = useValueListenable(nicknameController(ref)).text;
    final email = useValueListenable(emailController(ref)).text;
    final password = useValueListenable(passwordController(ref)).text;
    final confirmation = useValueListenable(confirmationController(ref)).text;
    final valid =
        validateNickname(nickname) == null &&
        validateEmail(email) == null &&
        validatePassword(password) == null &&
        validateConfirmation(ref, confirmation) == null;
    return Align(
      alignment: Alignment.bottomCenter,
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 452),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SizedBox(
            width: double.infinity,
            child: AuthSubmitButton(
              label: busy ? '가입 중...' : '가입하기',
              busy: busy,
              onPressed: busy || !valid ? null : () => onSubmit(ref),
            ),
          ),
        ),
      ),
    );
  }
}
