part of '../imports/view_imports.dart';

class _MoreTabBody extends StatelessWidget {
  const _MoreTabBody();

  @override
  Widget build(BuildContext context) {
    context.locale;
    final items = MoreItemEntity.menuItems;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          // color: AppColors.primary50,
          padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 14.h),
          decoration: BoxDecoration(
            color: AppColors.primary50,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(18.r),
              bottomRight: Radius.circular(18.r),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(top: 12.h),
              child: const InnerAppBar(
                showSearch: true,
                showNotification: true,
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(top: 8.h, bottom: 90.h),
              itemCount: items.length,
              separatorBuilder: (_, _) => 8.szH,
              itemBuilder: (_, i) => MoreMenuCardWidget(menuItem: items[i]),
            ),
          ),
        ),
      ],
    );
  }
}
