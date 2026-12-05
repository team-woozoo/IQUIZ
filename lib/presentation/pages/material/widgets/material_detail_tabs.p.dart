part of '../material_detail_page.dart';

class _MaterialDetailTabs extends StatelessWidget {
  const _MaterialDetailTabs({required this.selected, required this.onSelected});

  final _MaterialDetailTab selected;
  final ValueChanged<_MaterialDetailTab> onSelected;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: AppColor.segmentedBackground,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        for (final tab in _MaterialDetailTab.values)
          Expanded(
            child: Semantics(
              selected: selected == tab,
              button: true,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: selected == tab ? AppColor.white : null,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: selected == tab
                      ? const [
                          BoxShadow(
                            color: Color(0x1F000000),
                            offset: Offset(0, 2),
                            blurRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    key: ValueKey('material_tab_${tab.index}'),
                    borderRadius: BorderRadius.circular(6),
                    onTap: () => onSelected(tab),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 36),
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      alignment: Alignment.center,
                      child: Text(
                        tab.label,
                        style: selected == tab
                            ? AppTextStyle.semiBold(15, 21.75)
                            : AppTextStyle.medium(
                                15,
                                21.75,
                              ).copyWith(color: AppColor.secondaryText),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
