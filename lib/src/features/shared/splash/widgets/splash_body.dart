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
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.secondary800,
            AppColors.secondary600,
            AppColors.primary500,
          ],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const _SplashGlow(),
          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: _SplashContent(scale: _scale),
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft decorative blobs behind the logo for depth.
class _SplashGlow extends StatelessWidget {
  const _SplashGlow();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PositionedDirectional(
          top: -context.width * 0.25,
          end: -context.width * 0.2,
          child: _Blob(
            size: context.width * 0.7,
            color: AppColors.white.withValues(alpha: 0.06),
          ),
        ),
        PositionedDirectional(
          bottom: context.height * 0.1,
          start: -context.width * 0.3,
          child: _Blob(
            size: context.width * 0.8,
            color: AppColors.forth.withValues(alpha: 0.18),
          ),
        ),
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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
            child: Container(
              padding: EdgeInsets.all(22.r),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppCircular.r40),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.18),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: AppAssets.svg.appSvg.appLogo.image(
                width: context.width * 0.34,
                height: context.width * 0.34,
                fit: BoxFit.contain,
              ),
            ),
          ),
          28.szH,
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
            textColor: AppColors.secondary800,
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
