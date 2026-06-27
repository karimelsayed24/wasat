part of '../imports/view_imports.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return const Scaffold(
      backgroundColor: AppColors.main,
      body: _OnboardingBody(),
    );
  }
}
