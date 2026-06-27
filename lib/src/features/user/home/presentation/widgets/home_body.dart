part of '../imports/view_imports.dart';

class _HomeBody extends StatelessWidget {
  final int index;
  const _HomeBody(this.index);

  @override
  Widget build(BuildContext context) {
    switch (index) {
      case 0:
        return const HomeTabView();
      case 1:
        return FlavorConfig.isProvider
            ? const MyBookingTabView()
            : const ServicePresenterTabView();
      case 2:
        return const MyBookingTabView();
      case 3:
        return const MoreTabView();
      default:
        return const SizedBox.shrink();
    }
  }
}
