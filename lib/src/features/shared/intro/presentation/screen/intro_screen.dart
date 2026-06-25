part of '../imports/view_imports.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.locale;
    return BlocProvider(
      create: (_) => AppIntroCubit()..fetchAppIntro(),
      child: const Scaffold(
        body: _OnboardingBody(),
      ),
    );
  }
}
