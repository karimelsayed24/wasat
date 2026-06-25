part of '../imports/view_imports.dart';

class StaticPagesScreen extends StatelessWidget {
  final StaticPageTypeEnum pageType;

  const StaticPagesScreen({super.key, required this.pageType});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocProvider(
      create: (context) => injector<StaticPagesCubit>()
        ..fetchStaticPage(pageType),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                12.szH,
                InnerAppBar(
                  title: pageType.title,
                  showSearch: true,
                ),
                Expanded(child: StaticPagesBody(pageType: pageType)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
