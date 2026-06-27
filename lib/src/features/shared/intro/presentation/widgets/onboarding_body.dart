part of '../imports/view_imports.dart';

/// Static onboarding content (UI-only — no data layer / no video).
class _OnbPage {
  const _OnbPage({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;
}

class _OnboardingBody extends StatefulWidget {
  const _OnboardingBody();

  @override
  State<_OnboardingBody> createState() => _OnboardingBodyState();
}

class _OnboardingBodyState extends State<_OnboardingBody> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<_OnbPage> get _pages => [
        _OnbPage(
          icon: Icons.verified_user_rounded,
          title: LocaleKeys.onboardingTitleOne,
          subtitle: LocaleKeys.onboardingSubtitleOne,
        ),
        _OnbPage(
          icon: Icons.account_balance_wallet_rounded,
          title: LocaleKeys.onboardingTitleTwo,
          subtitle: LocaleKeys.onboardingSubtitleTwo,
        ),
        _OnbPage(
          icon: Icons.handshake_rounded,
          title: LocaleKeys.onboardingTitleThree,
          subtitle: LocaleKeys.onboardingSubtitleThree,
        ),
      ];

  bool get _isLastPage => _currentPage >= _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _finish() => Go.offAll(const LoginScreen());

  Future<void> _next() async {
    if (_isLastPage) {
      _finish();
    } else {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 340),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    context.locale;
    final pages = _pages;
    return BrandHeroBackground(
      deep: FlavorConfig.isProvider,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppPadding.pW16,
                AppPadding.pH12,
                AppPadding.pW16,
                0,
              ),
              child: Row(
                children: [
                  _SkipButton(onTap: _finish),
                  const Spacer(),
                  const LanguageSwitchWidget(),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) =>
                    _OnboardingPage(page: pages[index]),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppPadding.pW20,
                0,
                AppPadding.pW20,
                AppPadding.pH16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _OnboardingDots(count: pages.length, current: _currentPage),
                  20.szH,
                  LoadingButton(
                    title: _isLastPage
                        ? LocaleKeys.onboardingStartJourney
                        : LocaleKeys.introNext,
                    color: AppColors.white,
                    textColor: AppColors.primary,
                    borderRadius: AppCircular.r16,
                    onTap: _next,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.page});

  final _OnbPage page;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW20),
      child: Column(
        children: [
          const Spacer(flex: 3),
          const BrandLogoBadge(),
          const Spacer(flex: 2),
          GlassCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56.r,
                  height: 56.r,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Center(
                    child: Icon(page.icon, size: 28.r, color: AppColors.white),
                  ),
                ),
                18.szH,
                Text(
                  page.title,
                  textAlign: TextAlign.center,
                  style: context.textStyle.s24.bold.setWhiteColor.copyWith(
                    height: 1.25,
                  ),
                ),
                10.szH,
                Text(
                  page.subtitle,
                  textAlign: TextAlign.center,
                  style: context.textStyle.s14.medium.copyWith(
                    color: AppColors.white.withValues(alpha: 0.86),
                    height: 1.7,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding:
            EdgeInsetsDirectional.symmetric(horizontal: 15.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppCircular.infinity),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
        ),
        child: Text(
          LocaleKeys.introSkip,
          style: context.textStyle.s14.medium.copyWith(
            color: AppColors.white.withValues(alpha: 0.9),
          ),
        ),
      ),
    );
  }
}

class _OnboardingDots extends StatelessWidget {
  const _OnboardingDots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
          margin: EdgeInsetsDirectional.only(end: 6.w),
          width: isActive ? 24.w : 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.white
                : AppColors.white.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(AppCircular.r8),
          ),
        );
      }),
    );
  }
}
