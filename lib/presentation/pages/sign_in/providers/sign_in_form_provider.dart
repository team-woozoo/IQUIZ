import 'package:flutter/material.dart';
import 'package:iquiz/presentation/pages/sign_in/providers/sign_in_route_arg.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sign_in_form_provider.g.dart';

const _unset = Object();

final class SignInFormData {
  const SignInFormData({this.busy = false, this.error});

  final bool busy;
  final Exception? error;

  SignInFormData copyWith({bool? busy, Object? error = _unset}) =>
      SignInFormData(
        busy: busy ?? this.busy,
        error: identical(error, _unset) ? this.error : error as Exception?,
      );
}

@Riverpod(dependencies: [signInRouteArg])
class SignInForm extends _$SignInForm {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  SignInFormData build() {
    final initialEmail = ref.watch(signInRouteArgProvider);
    final email = TextEditingController(text: initialEmail);
    final password = TextEditingController();
    emailController = email;
    passwordController = password;
    ref.onDispose(() {
      email.dispose();
      password.dispose();
    });
    return const SignInFormData();
  }

  void setBusy({required bool busy}) => state = state.copyWith(busy: busy);

  void setError(Exception? error) => state = state.copyWith(error: error);

  void clearError() {
    if (state.error != null) state = state.copyWith(error: null);
  }
}
