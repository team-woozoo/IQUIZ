part of '../sign_in_page.dart';

class _SignInFields extends ConsumerWidget with SignInState, SignInEvent {
  const _SignInFields();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final busy = isBusy(ref);
    final error = formError(ref);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthTextField(
          controller: emailController(ref),
          label: '이메일',
          hintText: '이메일을 입력해주세요',
          enabled: !busy,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.username],
          errorText: authFieldError(error, 'email'),
          validator: validateEmail,
          onChanged: (_) => onFieldChanged(ref),
        ),
        const SizedBox(height: 20),
        AuthTextField(
          controller: passwordController(ref),
          label: '비밀번호',
          hintText: '비밀번호를 입력해주세요',
          enabled: !busy,
          password: true,
          autofillHints: const [AutofillHints.password],
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => onSubmit(ref),
          errorText: authFieldError(error, 'password'),
          validator: validatePassword,
          onChanged: (_) => onFieldChanged(ref),
        ),
      ],
    );
  }
}
