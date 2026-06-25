part of '../imports/view_imports.dart';

class AuthSuccessDialog {
  AuthSuccessDialog._();

  static Future<void> show(
    BuildContext context, {
    required String message,
    Duration visible = const Duration(seconds: 3),
  }) {
    final completer = Completer<void>();
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => _SuccessNotificationBanner(
        message: message,
        visible: visible,
        onDismiss: () {
          if (entry.mounted) entry.remove();
          if (!completer.isCompleted) completer.complete();
        },
      ),
    );

    overlay.insert(entry);
    return completer.future;
  }
}

class _SuccessNotificationBanner extends StatefulWidget {
  const _SuccessNotificationBanner({
    required this.message,
    required this.visible,
    required this.onDismiss,
  });

  final String message;
  final Duration visible;
  final VoidCallback onDismiss;

  @override
  State<_SuccessNotificationBanner> createState() =>
      _SuccessNotificationBannerState();
}

class _SuccessNotificationBannerState
    extends State<_SuccessNotificationBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offset;
  late final Animation<double> _fade;
  Timer? _autoDismiss;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _offset = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
    _autoDismiss = Timer(widget.visible, _dismiss);
  }

  @override
  void dispose() {
    _autoDismiss?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _dismiss() async {
    _autoDismiss?.cancel();
    if (!mounted) return;
    await _controller.reverse();
    widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: SlideTransition(
            position: _offset,
            child: FadeTransition(
              opacity: _fade,
              child: Material(
                color: Colors.transparent,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _dismiss,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.main,
                      borderRadius: BorderRadius.circular(18.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(14.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 32.r,
                              height: 32.r,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              padding: EdgeInsets.all(4.r),
                              child: AppAssets.svg.appSvg.appLogo.image(
                                fit: BoxFit.contain,
                              ),
                            ),
                            8.szW,
                            Text(
                              'ONE',
                              style: context.textStyle.s12.bold.copyWith(
                                color: AppColors.white,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'منذ دقيقة',
                              style: context.textStyle.s12.regular.copyWith(
                                color: AppColors.white.withValues(alpha: 0.75),
                              ),
                            ),
                          ],
                        ),
                        12.szH,
                        Text(
                          widget.message,
                          textAlign: TextAlign.right,
                          style: context.textStyle.s14.medium.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
