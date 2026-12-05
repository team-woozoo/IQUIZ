import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:iquiz/features/quiz/repositories/entities/study_material_entity.dart';
import 'package:iquiz/features/quiz/repositories/entities/wrong_answer_entity.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/my_wrong_answers_provider.dart';
import 'package:iquiz/presentation/pages/wrong_answers/providers/selected_wrong_answer_material_provider.dart';
import 'package:iquiz/presentation/providers/material/material_providers.dart';

mixin class WrongAnswersState {
  /// 미해결 오답 목록의 데이터·로딩·오류 상태를 구독
  AsyncValue<List<WrongAnswerEntity>> answersAsync(WidgetRef ref) =>
      ref.watch(myWrongAnswersProvider);

  /// 오답의 자료별 필터를 구성할 학습 자료 목록의 비동기 상태를 구독
  AsyncValue<List<StudyMaterialEntity>> materialsAsync(WidgetRef ref) =>
      ref.watch(myMaterialsProvider);

  /// 학습 자료와 오답을 합쳐 자료 ID별 제목 맵을 구성
  Map<int, String> availableMaterials(WidgetRef ref) => {
    for (final material
        in materialsAsync(ref).asData?.value ?? const <StudyMaterialEntity>[])
      material.materialId: material.title,
    for (final answer
        in answersAsync(ref).asData?.value ?? const <WrongAnswerEntity>[])
      answer.materialId: answer.materialTitle,
  };

  /// 현재 선택된 자료 필터 ID를 구독 (유효하지 않으면 null)
  int? selectedMaterialId(WidgetRef ref) {
    final selected = ref.watch(selectedWrongAnswerMaterialProvider);
    return availableMaterials(ref).containsKey(selected) ? selected : null;
  }

  /// [items]에서 [materialId]에 해당하는 오답만 반환
  List<WrongAnswerEntity> answersForMaterial(
    List<WrongAnswerEntity> items,
    int? materialId,
  ) {
    if (materialId == null) return items;
    return items.where((item) => item.materialId == materialId).toList();
  }
}
