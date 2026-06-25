part of '../imports/view_imports.dart';

class ServicePresenterTabView extends StatefulWidget {
  const ServicePresenterTabView({super.key});

  @override
  State<ServicePresenterTabView> createState() =>
      _ServicePresenterTabViewState();
}

class _ServicePresenterTabViewState extends State<ServicePresenterTabView> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    context.locale;
    return SafeArea(
      child: _PresenterTabBody(
        selectedTab: _selectedTab,
        onTabChanged: (i) => setState(() => _selectedTab = i),
      ),
    );
  }
}
