part of '../imports/view_imports.dart';

class _OtpTimerWidget extends StatefulWidget {
  const _OtpTimerWidget({this.onResend});

  final Future<void> Function()? onResend;

  static const int _defaultDuration = 152;

  @override
  State<_OtpTimerWidget> createState() => _OtpTimerWidgetState();
}

class _OtpTimerWidgetState extends State<_OtpTimerWidget> {
  late int _seconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _seconds = _OtpTimerWidget._defaultDuration;
    _start();
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_seconds <= 0) {
        timer.cancel();
        return;
      }
      setState(() => _seconds--);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formatted {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _resend() async {
    if (_seconds > 0) return;
    await widget.onResend?.call();
    if (!mounted) return;
    setState(() => _seconds = _OtpTimerWidget._defaultDuration);
    _start();
  }

  @override
  Widget build(BuildContext context) {
    final canResend = _seconds == 0;
    return Column(
      children: [
        Text(
          _formatted,
          textAlign: TextAlign.center,
          style: context.textStyle.s18.medium.copyWith(
            color: const Color(0xFFE3BE43),
          ),
        ),
        21.szH,
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: canResend ? _resend : null,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${LocaleKeys.authOtpDidNotReceive} ',
                  style: context.textStyle.s12.medium.setHintColor,
                ),
                TextSpan(
                  text: LocaleKeys.authOtpResend,
                  style: context.textStyle.s12.bold.setPrimaryColor.copyWith(
                    decoration: TextDecoration.underline,
                    color: canResend ? AppColors.primary : AppColors.hintText,
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
