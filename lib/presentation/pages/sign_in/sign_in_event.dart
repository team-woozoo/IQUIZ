import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/app/router/router.dart';
import 'package:iquiz/core/logger/log.dart';
import 'package:iquiz/presentation/pages/sign_in/providers/sign_in_form_provider.dart';
import 'package:iquiz/presentation/providers/user/user_auth_provider.dart';

mixin class SignInEvent {
  /// 입력한 계정으로 로그인하고 실패하면 폼의 오류 상태를 갱신
  /// 중복 요청을 차단하며 로그인 성공 시 자동 완성 입력을 확정
  Future<void> onSubmit(WidgetRef ref) async {
    final context = ref.context;
    if (ref.read(signInFormProvider).busy) return;
    final form = ref.read(signInFormProvider.notifier);
    form.clearError();
    if (!(form.formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    form.setBusy(busy: true);
    try {
      final result = await ref
          .read(userAuthProvider.notifier)
          .signIn(
            email: form.emailController.text.trim(),
            password: form.passwordController.text,
          );
      if (!context.mounted) return;
      result.fold(
        onSuccess: (_) => TextInput.finishAutofillContext(),
        onFailure: form.setError,
      );
    } catch (error, stackTrace) {
      Log.e('로그인 요청 처리 실패', error: error, stackTrace: stackTrace);
      if (context.mounted) {
        form.setError(error is Exception ? error : Exception('로그인 처리 실패'));
      }
    } finally {
      if (context.mounted) form.setBusy(busy: false);
    }
  }

  /// 입력이 변경되면 기존 로그인 오류를 초기화
  void onFieldChanged(WidgetRef ref) =>
      ref.read(signInFormProvider.notifier).clearError();

  /// [value]에 비밀번호가 입력됐는지 검사하고 오류 문구 또는 null을 반환
  String? validatePassword(String? value) =>
      value == null || value.isEmpty ? '비밀번호를 입력해 주세요.' : null;

  /// 회원가입 화면으로 이동
  void onSwitchAuthTapped(BuildContext context) =>
      const SignUpRoute().go(context);
}
