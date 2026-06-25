
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/update_password_params.dart';
import '../models/update_password_model.dart';

class UpdatePasswordCubit extends AsyncCubit<UpdatePasswordModel?> {
  UpdatePasswordCubit() : super(null);

  Future<void> updatePassword(UpdatePasswordParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<UpdatePasswordModel>(
        CrudBaseParams(
          api: ApiEndpoints.updatePassword,
          httpRequestType: HttpRequestType.patch,
          body: params.toJson(),
          mapper: (json) => UpdatePasswordModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Update Password");
      },
    );
  }
}
