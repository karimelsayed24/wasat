part of '../imports/view_imports.dart';

class _HomeCategoriesSection extends StatelessWidget {
  const _HomeCategoriesSection();

  @override
  Widget build(BuildContext context) {
    final categories = HomeCategoryEntity.mock;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: _SectionHeader(
            title: LocaleKeys.homeScheduleQuestion,
            onSeeAll: () => HomeParams.instance.updateNavValue(1),
          ),
        ),
        14.szH,
        SizedBox(
          height: 70.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            itemCount: categories.length,
            separatorBuilder: (_, _) => 12.szW,
            itemBuilder: (_, i) => _CategoryCard(category: categories[i]),
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const 
  _CategoryCard({required this.category});

  final HomeCategoryEntity category;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56.r,
            height: 56.r,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppCircular.r16),
              border: Border.all(color: AppColors.border),
              boxShadow: [AppColors.containerShadow],
            ),
            child: Center(
              child: Icon(
                category.icon,
                size: 24.r,
                color: AppColors.primary,
              ),
            ),
          ),
          6.szH,
          Text(
            category.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: context.textStyle.s10.medium.copyWith(
              color: AppColors.neutral700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Reusable section header: title at start + optional "see all" at end.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 18.h,
          decoration: BoxDecoration(
            gradient: AppColors.gradient,
            borderRadius: BorderRadius.circular(AppCircular.infinity),
          ),
        ),
        8.szW,
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyle.s16.bold.setMainTextColor,
          ),
        ),
        if (onSeeAll != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onSeeAll,
            child: Row(
              children: [
                Text(
                  LocaleKeys.homeViewAll,
                  style: context.textStyle.s12.medium.setPrimaryColor,
                ),
                2.szW,
                Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 12.r,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
