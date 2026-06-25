part of '../imports/view_imports.dart';

class _OnboardingPageWidget extends StatefulWidget {
  const _OnboardingPageWidget({
    required this.title,
    required this.subtitle,
    required this.videoAsset,
  });

  final String title;
  final String subtitle;
  final String videoAsset;

  @override
  State<_OnboardingPageWidget> createState() => _OnboardingPageWidgetState();
}

class _OnboardingPageWidgetState extends State<_OnboardingPageWidget> {
  late final VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoAsset)
      ..setLooping(true)
      ..setVolume(0);
    _controller.initialize().then((_) {
      if (!mounted) return;
      _controller.play();
      setState(() {});
    }).catchError((Object e, StackTrace s) {
      debugPrint('Video init failed for ${widget.videoAsset}: $e');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(color: AppColors.main),
        if (_controller.value.isInitialized)
          FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: _controller.value.size.width,
              height: _controller.value.size.height,
              child: VideoPlayer(_controller),
            ),
          ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.main.withValues(alpha: 0.55),
                AppColors.main.withValues(alpha: 0.0),
                AppColors.main.withValues(alpha: 0.85),
              ],
              stops: const [0.0, 0.35, 1.0],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.pW20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: context.textStyle.s24.bold.setWhiteColor.copyWith(
                  height: 1.3,
                ),
              ),
              12.szH,
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: context.textStyle.s14.medium.copyWith(
                  color: const Color(0xFFE5E5E6),
                  height: 1.6,
                ),
              ),
              120.szH,
            ],
          ),
        ),
      ],
    );
  }
}
