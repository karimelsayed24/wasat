
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/forget_password_reset_params.dart';
import '../models/forget_password_reset_model.dart';

class ForgetPasswordResetCubit extends AsyncCubit<ForgetPasswordResetModel?> {
  ForgetPasswordResetCubit() : super(null);

  Future<void> forgetPasswordReset(ForgetPasswordResetParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ForgetPasswordResetModel>(
        CrudBaseParams(
          api: ApiEndpoints.forgetPasswordReset,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ForgetPasswordResetModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Forget Password (reset)");
      },
    );
  }
}
