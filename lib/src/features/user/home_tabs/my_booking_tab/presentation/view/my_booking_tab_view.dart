part of '../imports/view_imports.dart';

class MyBookingTabView extends StatelessWidget {
  const MyBookingTabView({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return const SafeArea(bottom: false, child: _MyBookingTabBody());
  }
}
