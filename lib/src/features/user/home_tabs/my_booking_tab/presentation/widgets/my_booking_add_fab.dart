part of '../imports/view_imports.dart';

class _MyBookingAddFab extends StatelessWidget {
  const _MyBookingAddFab();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => HomeParams.instance.updateNavValue(1),
      behavior: HitTestBehavior.opaque,
      child: AppAssets.svg.appSvg.addInq.svg(),
    );
  }
}
