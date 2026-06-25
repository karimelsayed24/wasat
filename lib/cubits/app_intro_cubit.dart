import '../endpoints/api_endpoints.dart';
import '../models/app_intro_model.dart';
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';

class AppIntroCubit extends AsyncCubit<List<AppIntroModel>> {
  AppIntroCubit() : super(const []);

  Future<void> fetchAppIntro() async {
    await executeAsync(
      operation: () => baseCrudUseCase.call<List<AppIntroModel>>(
        CrudBaseParams<List<AppIntroModel>>(
          api: ApiEndpoints.appIntro,
          httpRequestType: HttpRequestType.get,
          mapper: (json) => (json['data'] as List)
              .map((e) => AppIntroModel.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      ),
      showErrorToast: false,
    );
  }
}
