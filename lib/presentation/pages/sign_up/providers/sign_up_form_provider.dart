import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sign_up_form_provider.g.dart';

const _unset = Object();

final class SignUpFormData {
  const SignUpFormData({this.busy = false, this.error});

  final bool busy;
  final Exception? error;

  SignUpFormData copyWith({bool? busy, Object? error = _unset}) =>
      SignUpFormData(
        busy: busy ?? this.busy,
        error: identical(error, _unset) ? this.error : error as Exception?,
      );
}

@riverpod
class SignUpForm extends _$SignUpForm {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController nicknameController;
  late TextEditingController passwordController;
  late TextEditingController confirmationController;

  @override
  SignUpFormData build() {
    final email = TextEditingController();
    final nickname = TextEditingController();
    final password = TextEditingController();
    final confirmation = TextEditingController();
    emailController = email;
    nicknameController = nickname;
    passwordController = password;
    confirmationController = confirmation;
    ref.onDispose(() {
      email.dispose();
      nickname.dispose();
      password.dispose();
      confirmation.dispose();
    });
    return const SignUpFormData();
  }

  void setBusy({required bool busy}) => state = state.copyWith(busy: busy);

  void setError(Exception? error) => state = state.copyWith(error: error);

  void clearError() {
    if (state.error != null) state = state.copyWith(error: null);
  }
}
