// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_generation_route_arg.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(quizGenerationRouteArg)
final quizGenerationRouteArgProvider = QuizGenerationRouteArgProvider._();

final class QuizGenerationRouteArgProvider
    extends
        $FunctionalProvider<
          QuizGenerationRouteArg,
          QuizGenerationRouteArg,
          QuizGenerationRouteArg
        >
    with $Provider<QuizGenerationRouteArg> {
  QuizGenerationRouteArgProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizGenerationRouteArgProvider',
        isAutoDispose: true,
        dependencies: <ProviderOrFamily>[],
        $allTransitiveDependencies: <ProviderOrFamily>[],
      );

  @override
  String debugGetCreateSourceHash() => _$quizGenerationRouteArgHash();

  @$internal
  @override
  $ProviderElement<QuizGenerationRouteArg> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuizGenerationRouteArg create(Ref ref) {
    return quizGenerationRouteArg(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizGenerationRouteArg value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizGenerationRouteArg>(value),
    );
  }
}

String _$quizGenerationRouteArgHash() =>
    r'13ca1620e97d573a8021530aeb3314cccbc4fcb8';
