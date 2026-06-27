part of '../imports/view_imports.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashState.initial());

  // UI-only: no base-url / network bootstrapping.
  void initApp(BuildContext context) {}

  Future<void> proceedToNextScreen(BuildContext context) async {
    final result = await UserCubit.instance.init();
    if (!context.mounted) return;
    // Logged-in users go home; everyone else starts at onboarding → login.
    if (result) {
      Go.to(const HomeScreen());
    } else {
      Go.to(const IntroScreen());
    }
  }
}
