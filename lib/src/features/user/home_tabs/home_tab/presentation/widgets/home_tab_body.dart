part of '../imports/view_imports.dart';

class _HomeTabBody extends StatelessWidget {
  const _HomeTabBody();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.scaffoldBackground,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const HomeHeaderWidget(),
            17.szH,
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 30.w),
              child: const _HomeHeroOfferWidget(),
            ),

             14.szH,
            const _HomeStatsSection(),
           
            16.szH,
            Padding(
              padding: EdgeInsets.only(right: 18.w, left: 69.w),
              child: const _HomeDiscoverButton(),
            ),
            24.szH,
            const _HomeCategoriesSection(),
            24.szH,
          ],
        ),
      ),
    );
  }
}
