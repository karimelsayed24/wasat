
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/update_profile_params.dart';
import '../models/update_profile_model.dart';

class UpdateProfileCubit extends AsyncCubit<UpdateProfileModel?> {
  UpdateProfileCubit() : super(null);

  Future<void> updateProfile(UpdateProfileParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<UpdateProfileModel>(
        CrudBaseParams(
          api: ApiEndpoints.updateProfile,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => UpdateProfileModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Update Profile");
      },
    );
  }
}
