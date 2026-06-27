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
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          14.szH,
          const _PresenterTopActions(),
          18.szH,
          _PresenterTabsBar(
            selectedIndex: selectedTab,
            onChanged: onTabChanged,
          ),
          16.szH,
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(top: 2.h, bottom: 24.h),
              itemCount: PresenterEntity.mock.length,
              separatorBuilder: (_, _) => 14.szH,
              itemBuilder: (_, i) =>
                  _PresenterListCard(presenter: PresenterEntity.mock[i]),
            ),
          ),
        ],
      ),
    );
  }
}
