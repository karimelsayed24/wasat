part of '../imports/view_imports.dart';

class _OnboardingBody extends StatelessWidget {
  const _OnboardingBody();

  @override
  Widget build(BuildContext context) {
    context.locale;
    return AsyncBlocBuilder<AppIntroCubit, List<AppIntroModel>>(
      skeletonBuilder: (context) => _OnboardingPager(
        intros: List<AppIntroModel>.generate(2, (_) => AppIntroModel.initial()),
      ),
      builder: (context, intros) {
        if (intros.isEmpty) {
          return _OnboardingPager(
            intros: [AppIntroModel.initial()],
          );
        }
        return _OnboardingPager(intros: intros);
      },
    );
  }
}

class _OnboardingPager extends StatefulWidget {
  const _OnboardingPager({required this.intros});

  final List<AppIntroModel> intros;

  @override
  State<_OnboardingPager> createState() => _OnboardingPagerState();
}

class _OnboardingPagerState extends State<_OnboardingPager> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late final List<String> _videoAssets = [
    AppAssets.svg.baseSvg.onboardingV,
    AppAssets.svg.baseSvg.onboardingV2,
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int get _pagesCount => widget.intros.length;
  bool get _isLastPage => _currentPage >= _pagesCount - 1;

  void _onSkip() => Go.offAll(const LoginScreen());

  Future<void> _onPrimaryButton() async {
    if (_isLastPage) {
      Go.offAll(const LoginScreen());
    } else {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOut,
      );
    }
  }

  String _videoFor(int index) => _videoAssets[index % _videoAssets.length];

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: _pagesCount,
          onPageChanged: (i) => setState(() => _currentPage = i),
          itemBuilder: (context, index) {
            final intro = widget.intros[index];
            return _OnboardingPageWidget(
              title: intro.title,
              subtitle: intro.description,
              videoAsset: _videoFor(index),
            );
          },
        ),
        PositionedDirectional(
          top: 0,
          start: 0,
          end: 0,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                AppPadding.pW16,
                AppPadding.pH16,
                AppPadding.pW16,
                0,
              ),
              child: _OnboardingHeader(onSkip: _onSkip),
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.bottomCenter,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppPadding.pW20,
                0,
                AppPadding.pW20,
                AppPadding.pH16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _OnboardingDots(
                    count: _pagesCount,
                    current: _currentPage,
                  ),
                  20.szH,
                  LoadingButton(
                    title: _isLastPage
                        ? LocaleKeys.onboardingStartJourney
                        : LocaleKeys.introNext,
                    color: AppColors.primary,
                    borderRadius: 16.r,
                    onTap: _onPrimaryButton,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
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
          width: isActive ? 22.w : 8.w,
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

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader({required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onSkip,
          child: Text(
            LocaleKeys.introSkip,
            style: context.textStyle.s14.medium.copyWith(
              color: const Color(0xFFF2F2F3),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: AppAssets.svg.appSvg.appLogo.image(
              width: 78.r,
              height: 78.r,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const LanguageSwitchWidget(),
      ],
    );
  }
}
