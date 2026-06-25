
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/change_language_params.dart';
import '../models/change_language_model.dart';

class ChangeLanguageCubit extends AsyncCubit<ChangeLanguageModel?> {
  ChangeLanguageCubit() : super(null);

  Future<void> changeLanguage(ChangeLanguageParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ChangeLanguageModel>(
        CrudBaseParams(
          api: ApiEndpoints.changeLanguage,
          httpRequestType: HttpRequestType.patch,
          body: params.toJson(),
          mapper: (json) => ChangeLanguageModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Change Language");
      },
    );
  }
}
