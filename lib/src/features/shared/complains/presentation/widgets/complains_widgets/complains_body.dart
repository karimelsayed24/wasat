part of '../../imports/view_imports.dart';

class _ComplainsBody extends StatelessWidget {
  const _ComplainsBody();

  @override
  Widget build(BuildContext context) {
    final items = ComplainEntity.mockData;
    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 0),
              child: InnerAppBar(title: LocaleKeys.moreComplaintsFiled),
            ),
            18.szH,
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 100.h),
                itemCount: items.length,
                separatorBuilder: (_, _) => 14.szH,
                itemBuilder: (_, i) => _ComplainCardWidget(item: items[i]),
              ),
            ),
          ],
        ),
        PositionedDirectional(
          bottom: 24.h,
          end: 24.w,
          child: const _AddComplaintButton(),
        ),
      ],
    );
  }
}

class _AddComplaintButton extends StatelessWidget {
  const _AddComplaintButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _ComplainSheet.show(),
      child: Container(
        width: 52.r,
        height: 52.r,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [AppColors.containerShadow],
        ),
        child: Center(
          child: Icon(Icons.add_rounded, size: 26.r, color: AppColors.white),
        ),
      ),
    );
  }
}
