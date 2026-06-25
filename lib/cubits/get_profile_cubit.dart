
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/get_profile_params.dart';
import '../models/get_profile_model.dart';

class GetProfileCubit extends AsyncCubit<GetProfileModel?> {
  GetProfileCubit() : super(null);

  Future<void> getProfile(GetProfileParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<GetProfileModel>(
        CrudBaseParams(
          api: ApiEndpoints.getProfile,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => GetProfileModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Get Profile");
      },
    );
  }
}
