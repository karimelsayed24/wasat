part of '../imports/view_imports.dart';

class _HomeCategoriesSection extends StatelessWidget {
  const _HomeCategoriesSection();

  @override
  Widget build(BuildContext context) {
    final categories = HomeCategoryEntity.mock;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 28.r,
                height: 28.r,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppCircular.r10),
                ),
                child: Center(
                  child: Icon(
                    Icons.search_rounded,
                    size: 14.r,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                LocaleKeys.homeScheduleQuestion,
                style: context.textStyle.s14.bold.setMainTextColor,
              ),
            ],
          ),
          14.szH,
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8.h,
              crossAxisSpacing: 8.w,
              childAspectRatio: 2.6,
            ),
            itemBuilder: (_, i) => _CategoryChip(category: categories[i]),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.category});

  final HomeCategoryEntity category;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppCircular.r12),
        border: Border.all(color: AppColors.border),
        boxShadow: [AppColors.containerShadow],
      ),
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(category.icon, size: 12.r, color: AppColors.primary),
          4.szW,
          Flexible(
            child: Text(
              category.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyle.s10.medium.copyWith(
                color: AppColors.greyDarkActive,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
