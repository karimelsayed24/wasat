
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/get_settings_params.dart';
import '../models/get_settings_model.dart';

class GetSettingsCubit extends AsyncCubit<GetSettingsModel?> {
  GetSettingsCubit() : super(null);

  Future<void> getSettings(GetSettingsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<GetSettingsModel>(
        CrudBaseParams(
          api: ApiEndpoints.getSettings,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => GetSettingsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Get Settings");
      },
    );
  }
}
