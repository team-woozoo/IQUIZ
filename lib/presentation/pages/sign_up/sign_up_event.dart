import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/di/auth/auth.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/core/logger/log.dart';
import 'package:iquiz/presentation/pages/sign_up/providers/sign_up_form_provider.dart';

mixin class SignUpEvent {
  /// 입력을 검증한 뒤 회원가입을 요청하고 실패하면 폼의 오류 상태를 갱신
  /// 중복 요청을 차단하며 성공 시 이메일을 전달해 로그인 화면으로 이동하고 완료를 안내
  Future<void> onSubmit(WidgetRef ref) async {
    final context = ref.context;
    if (ref.read(signUpFormProvider).busy) return;
    final form = ref.read(signUpFormProvider.notifier);
    form.clearError();
    if (!(form.formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    form.setBusy(busy: true);
    try {
      final result = await ref.read(signUpUseCaseProvider)(
        email: form.emailController.text.trim(),
        password: form.passwordController.text,
        nickname: form.nicknameController.text.trim(),
      );
      if (!context.mounted) return;
      result.fold(
        onSuccess: (_) {
          SignInRoute(email: form.emailController.text.trim()).go(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('회원가입이 완료되었습니다. 로그인해 주세요.')),
          );
        },
        onFailure: form.setError,
      );
    } catch (error, stackTrace) {
      Log.e('회원가입 요청 처리 실패', error: error, stackTrace: stackTrace);
      if (context.mounted) {
        form.setError(error is Exception ? error : Exception('회원가입 처리 실패'));
      }
    } finally {
      if (context.mounted) form.setBusy(busy: false);
    }
  }

  /// 입력이 변경되면 기존 회원가입 오류를 초기화
  void onFieldChanged(WidgetRef ref) =>
      ref.read(signUpFormProvider.notifier).clearError();

  /// [value]의 닉네임이 비어 있지 않고 공백 제거 후 50자 이내인지 검사
  /// 검증 실패 시 안내 문구를, 통과하면 null을 반환
  String? validateNickname(String? value) =>
      value == null || value.trim().isEmpty
      ? '닉네임을 입력해 주세요.'
      : value.trim().length > 50
      ? '닉네임은 50자 이내로 입력해 주세요.'
      : null;

  /// [value]의 비밀번호가 8~64자인지 검사하고 오류 문구 또는 null을 반환
  String? validatePassword(String? value) => value == null || value.isEmpty
      ? '비밀번호를 입력해 주세요.'
      : value.length < 8 || value.length > 64
      ? '비밀번호는 8~64자로 입력해 주세요.'
      : null;

  /// [value]가 비어 있지 않고 현재 비밀번호와 일치하는지 검사
  /// 검증 실패 시 안내 문구를, 일치하면 null을 반환
  String? validateConfirmation(WidgetRef ref, String? value) =>
      value == null || value.isEmpty
      ? '비밀번호를 다시 입력해 주세요.'
      : value != ref.read(signUpFormProvider.notifier).passwordController.text
      ? '비밀번호가 서로 달라요'
      : null;

  /// 로그인 화면으로 이동
  void onSwitchAuthTapped(BuildContext context) =>
      const SignInRoute().go(context);
}
