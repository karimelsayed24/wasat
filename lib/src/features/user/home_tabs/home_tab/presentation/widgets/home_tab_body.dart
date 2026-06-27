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
            22.szH,
            const _HomeBannersSection(),
            26.szH,
            if (FlavorConfig.isProvider)
              // Provider home → incoming requests to quote.
              const _HomeProviderRequestsSection()
            else ...[
              // Client home → services + top providers.
              const _HomeCategoriesSection(),
              26.szH,
              const _HomeTopProvidersSection(),
            ],
            28.szH,
          ],
        ),
      ),
    );
  }
}
