// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SignUpForm)
final signUpFormProvider = SignUpFormProvider._();

final class SignUpFormProvider
    extends $NotifierProvider<SignUpForm, SignUpFormData> {
  SignUpFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signUpFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signUpFormHash();

  @$internal
  @override
  SignUpForm create() => SignUpForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignUpFormData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignUpFormData>(value),
    );
  }
}

String _$signUpFormHash() => r'0421ce6cd90999882bec3a909b91459d453da1b3';

abstract class _$SignUpForm extends $Notifier<SignUpFormData> {
  SignUpFormData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SignUpFormData, SignUpFormData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SignUpFormData, SignUpFormData>,
              SignUpFormData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
