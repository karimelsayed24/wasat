part of '../imports/view_imports.dart';

class _SplashBody extends StatefulWidget {
  const _SplashBody();

  @override
  State<_SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<_SplashBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BrandHeroBackground(
      deep: FlavorConfig.isProvider,
      child: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: _SplashContent(scale: _scale),
        ),
      ),
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent({required this.scale});

  final Animation<double> scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pH20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(flex: 4),
          ScaleTransition(
            scale: scale,
            child: BrandLogoBadge(size: context.width * 0.34),
          ),
          26.szH,
          Text(
            LocaleKeys.splashWelcomeTitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s22.bold.setWhiteColor,
          ),
          10.szH,
          Text(
            LocaleKeys.splashWelcomeSubtitle,
            textAlign: TextAlign.center,
            style: context.textStyle.s13.medium.copyWith(
              color: AppColors.white.withValues(alpha: 0.82),
              height: 1.6,
            ),
          ),
          const Spacer(flex: 5),
          LoadingButton(
            title: LocaleKeys.startNow,
            color: AppColors.white,
            textColor: AppColors.primary,
            borderRadius: AppCircular.r16,
            onTap: () =>
                context.read<SplashCubit>().proceedToNextScreen(context),
          ),
          24.szH,
        ],
      ),
    );
  }
}
