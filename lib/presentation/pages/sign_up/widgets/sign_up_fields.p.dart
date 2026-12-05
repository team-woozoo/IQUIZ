part of '../sign_up_page.dart';

class _SignUpFields extends HookConsumerWidget with SignUpState, SignUpEvent {
  const _SignUpFields();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nicknameCtrl = nicknameController(ref);
    final emailCtrl = emailController(ref);
    final passwordCtrl = passwordController(ref);
    final confirmationCtrl = confirmationController(ref);
    final busy = isBusy(ref);
    final error = formError(ref);
    final nickname = useValueListenable(nicknameCtrl).text;
    final email = useValueListenable(emailCtrl).text;
    final password = useValueListenable(passwordCtrl).text;
    // 비밀번호를 바꿔도 확인란의 일치 여부를 다시 검증
    useValueListenable(confirmationCtrl);
    final passwordValid = validatePassword(password) == null;
    final mixedPassword =
        RegExp('[a-zA-Z]').hasMatch(password) &&
        RegExp('[0-9]').hasMatch(password);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthTextField(
          controller: nicknameCtrl,
          label: '닉네임',
          hintText: '닉네임을 입력해주세요',
          enabled: !busy,
          autofillHints: const [AutofillHints.nickname],
          errorText: authFieldError(error, 'nickname'),
          helperText:
              nickname.trim().isNotEmpty && validateNickname(nickname) == null
              ? '사용할 수 있는 닉네임이에요'
              : null,
          validator: validateNickname,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onChanged: (_) => onFieldChanged(ref),
        ),
        const SizedBox(height: 20),
        AuthTextField(
          controller: emailCtrl,
          label: '이메일',
          hintText: '이메일을 입력해주세요',
          enabled: !busy,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          errorText: authFieldError(error, 'email'),
          helperText: email.isNotEmpty && validateEmail(email) == null
              ? '사용할 수 있는 이메일이에요'
              : null,
          validator: validateEmail,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onChanged: (_) => onFieldChanged(ref),
        ),
        const SizedBox(height: 20),
        AuthTextField(
          controller: passwordCtrl,
          label: '비밀번호',
          hintText: '비밀번호를 입력해주세요',
          enabled: !busy,
          password: true,
          autofillHints: const [AutofillHints.newPassword],
          errorText: authFieldError(error, 'password'),
          helperText: passwordValid
              ? mixedPassword
                    ? '8자 이상, 영문과 숫자를 섞어 만들었어요'
                    : '8자 이상으로 입력했어요'
              : null,
          validator: validatePassword,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onChanged: (_) => onFieldChanged(ref),
        ),
        const SizedBox(height: 20),
        AuthTextField(
          controller: confirmationCtrl,
          label: '비밀번호 확인',
          hintText: '비밀번호를 다시 입력해주세요',
          enabled: !busy,
          password: true,
          autofillHints: const [AutofillHints.newPassword],
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => onSubmit(ref),
          validator: (value) => validateConfirmation(ref, value),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          onChanged: (_) => onFieldChanged(ref),
        ),
      ],
    );
  }
}
