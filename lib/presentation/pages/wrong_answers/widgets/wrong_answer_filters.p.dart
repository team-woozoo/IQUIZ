part of '../wrong_answers_page.dart';

class _WrongAnswerFilters extends ConsumerWidget
    with WrongAnswersState, WrongAnswersEvent {
  const _WrongAnswerFilters();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final materials = availableMaterials(ref);
    final selectedId = selectedMaterialId(ref);
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            _chip(ref, null, '전체', selectedId == null),
            for (final material in materials.entries) ...[
              const SizedBox(width: 8),
              _chip(
                ref,
                material.key,
                material.value,
                selectedId == material.key,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _chip(WidgetRef ref, int? id, String title, bool selected) =>
      Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? AppColor.dark : AppColor.white,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            key: ValueKey('wrong_answer_filter_${id ?? 'all'}'),
            borderRadius: BorderRadius.circular(999),
            onTap: () => onMaterialSelected(ref, id),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                title,
                style:
                    (selected
                            ? AppTextStyle.semiBold(14, 19.6)
                            : AppTextStyle.medium(14, 19.6))
                        .copyWith(
                          color: selected
                              ? AppColor.white
                              : AppColor.secondaryText,
                        ),
              ),
            ),
          ),
        ),
      );
}
