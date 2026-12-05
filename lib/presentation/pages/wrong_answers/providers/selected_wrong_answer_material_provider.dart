import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_wrong_answer_material_provider.g.dart';

@riverpod
class SelectedWrongAnswerMaterial extends _$SelectedWrongAnswerMaterial {
  @override
  int? build() => null;

  void select(int? materialId) => state = materialId;
}
