part of '../imports/view_imports.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashState.initial());

  Future<void>? _baseUrlReady;

  void initApp(BuildContext context) {
    final baseUrlCubit = context.read<BaseUrlCubit>();
    _baseUrlReady = baseUrlCubit.fetchBaseUrl().then((result) async {
      if (result) {
        await injector<NetworkService>().updateBaseUrl();
      }
    });
  }

  Future<void> proceedToNextScreen(BuildContext context) async {
    await _baseUrlReady;
    final result = await UserCubit.instance.init();
    if (!context.mounted) return;
    if (result) {
      Go.to(const HomeScreen());
    } else {
      Go.to(const IntroScreen());
    }
  }
}
