
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/privacy_params.dart';
import '../models/privacy_model.dart';

class PrivacyCubit extends AsyncCubit<PrivacyModel?> {
  PrivacyCubit() : super(null);

  Future<void> privacy(PrivacyParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<PrivacyModel>(
        CrudBaseParams(
          api: ApiEndpoints.privacy,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => PrivacyModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Privacy");
      },
    );
  }
}
