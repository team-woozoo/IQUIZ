part of '../material_detail_page.dart';

enum _MaterialDetailTab {
  analysis('분석'),
  history('기록');

  const _MaterialDetailTab(this.label);
  final String label;
}

class _MaterialDetailScaffold extends HookConsumerWidget
    with MaterialDetailState, MaterialDetailEvent {
  const _MaterialDetailScaffold({required this.materialId});

  final int materialId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = useState(_MaterialDetailTab.analysis);
    final openingQuiz = useState(false);
    final material = materialAsync(ref, materialId);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Column(
          children: [
            _MaterialDetailToolbar(
              title: material.asData?.value?.title ?? '자료 상세',
              onBack: () => onBackTapped(context),
            ),
            Expanded(
              child: material.when(
                skipLoadingOnReload: false,
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => _MaterialMessage(
                  message: materialError(error),
                  onRetry: () => onRetryMaterial(ref, materialId),
                ),
                data: (item) {
                  if (item == null) {
                    return const _MaterialMessage(
                      message: '로그인 후 자료를 확인해 주세요.',
                    );
                  }

                  return Stack(
                    children: [
                      _MaterialDetailScrollView(
                        materialId: materialId,
                        material: item,
                        tab: tab.value,
                        onTabSelected: (selected) => tab.value = selected,
                        onRefresh: () => onRefresh(ref, materialId),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: _MaterialPlayAction(
                          busy: openingQuiz.value,
                          onPressed: () => onPlayTapped(
                            ref,
                            item,
                            openingQuiz,
                            buildSelectionSheet: (_) =>
                                _MaterialQuizSelectionSheet(material: item),
                          ),
                          onGenerate: () => onGenerateTapped(context, item),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MaterialDetailScrollView extends StatelessWidget {
  const _MaterialDetailScrollView({
    required this.materialId,
    required this.material,
    required this.tab,
    required this.onTabSelected,
    required this.onRefresh,
  });

  final int materialId;
  final StudyMaterialEntity material;
  final _MaterialDetailTab tab;
  final ValueChanged<_MaterialDetailTab> onTabSelected;
  final RefreshCallback onRefresh;

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    color: AppColor.brandColor,
    onRefresh: onRefresh,
    child: CustomScrollView(
      key: PageStorageKey('material_${materialId}_${tab.index}'),
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          sliver: SliverToBoxAdapter(
            child: _MaterialSummary(material: material),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 24),
          sliver: SliverToBoxAdapter(
            child: _MaterialDetailTabs(
              selected: tab,
              onSelected: onTabSelected,
            ),
          ),
        ),
        if (material.generating)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                '문제 만드는 중...',
                style: AppTextStyle.body2.copyWith(color: AppColor.brandColor),
              ),
            ),
          ),
        switch (tab) {
          _MaterialDetailTab.analysis => _MaterialConceptList(
            materialId: materialId,
          ),
          _MaterialDetailTab.history => _MaterialHistoryList(
            materialId: materialId,
          ),
        },
        SliverToBoxAdapter(
          child: SizedBox(
            // 마지막 항목과 하단 바 사이에 간격 16이 남도록 스크롤 끝에 공간을 둔다.
            height: 52 + (AppSize.bottomInsetOf(context) + 10) * 2 + 16,
          ),
        ),
      ],
    ),
  );
}
