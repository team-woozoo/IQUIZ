// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_generation_request_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuizGenerationRequest)
final quizGenerationRequestProvider = QuizGenerationRequestProvider._();

final class QuizGenerationRequestProvider
    extends $NotifierProvider<QuizGenerationRequest, QuizUploadRequest> {
  QuizGenerationRequestProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizGenerationRequestProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[quizGenerationRouteArgProvider],
        $allTransitiveDependencies: <ProviderOrFamily>[
          QuizGenerationRequestProvider.$allTransitiveDependencies0,
        ],
      );

  static final $allTransitiveDependencies0 = quizGenerationRouteArgProvider;

  @override
  String debugGetCreateSourceHash() => _$quizGenerationRequestHash();

  @$internal
  @override
  QuizGenerationRequest create() => QuizGenerationRequest();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizUploadRequest value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizUploadRequest>(value),
    );
  }
}

String _$quizGenerationRequestHash() =>
    r'd967d2234040791d2a8ebbdbe81b748c4db330e9';

abstract class _$QuizGenerationRequest extends $Notifier<QuizUploadRequest> {
  QuizUploadRequest build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<QuizUploadRequest, QuizUploadRequest>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<QuizUploadRequest, QuizUploadRequest>,
              QuizUploadRequest,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
