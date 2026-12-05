// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_upload_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuizUploadForm)
final quizUploadFormProvider = QuizUploadFormProvider._();

final class QuizUploadFormProvider
    extends $NotifierProvider<QuizUploadForm, QuizUploadFormData> {
  QuizUploadFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizUploadFormProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[quizUploadRouteArgProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          QuizUploadFormProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = quizUploadRouteArgProvider;

  @override
  String debugGetCreateSourceHash() => _$quizUploadFormHash();

  @$internal
  @override
  QuizUploadForm create() => QuizUploadForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizUploadFormData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizUploadFormData>(value),
    );
  }
}

String _$quizUploadFormHash() => r'be72bee8fa6a398a710febb90a14242b74fecfed';

abstract class _$QuizUploadForm extends $Notifier<QuizUploadFormData> {
  QuizUploadFormData build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<QuizUploadFormData, QuizUploadFormData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<QuizUploadFormData, QuizUploadFormData>,
              QuizUploadFormData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
