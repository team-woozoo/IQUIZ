// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_upload_route_arg.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(quizUploadRouteArg)
final quizUploadRouteArgProvider = QuizUploadRouteArgProvider._();

final class QuizUploadRouteArgProvider
    extends
        $FunctionalProvider<
          QuizUploadRouteArg,
          QuizUploadRouteArg,
          QuizUploadRouteArg
        >
    with $Provider<QuizUploadRouteArg> {
  QuizUploadRouteArgProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizUploadRouteArgProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$quizUploadRouteArgHash();

  @$internal
  @override
  $ProviderElement<QuizUploadRouteArg> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuizUploadRouteArg create(Ref ref) {
    return quizUploadRouteArg(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizUploadRouteArg value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizUploadRouteArg>(value),
    );
  }
}

String _$quizUploadRouteArgHash() =>
    r'832d9f8c60474e76e81d8db87a9d64e6458c5f58';
