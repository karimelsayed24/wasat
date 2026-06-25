part of '../imports/view_imports.dart';

class _PresenterTabBody extends StatelessWidget {
  const _PresenterTabBody({
    required this.selectedTab,
    required this.onTabChanged,
  });

  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          12.szH,
          const _PresenterTopActions(),
          18.szH,
          _PresenterTabsBar(
            selectedIndex: selectedTab,
            onChanged: onTabChanged,
          ),
          14.szH,
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: PresenterEntity.mock.length,
              separatorBuilder: (_, _) => 10.szH,
              itemBuilder: (_, i) =>
                  _PresenterListCard(presenter: PresenterEntity.mock[i]),
            ),
          ),
        ],
      ),
    );
  }
}
