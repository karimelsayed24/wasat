
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/forget_password_send_code_params.dart';
import '../models/forget_password_send_code_model.dart';

class ForgetPasswordSendCodeCubit extends AsyncCubit<ForgetPasswordSendCodeModel?> {
  ForgetPasswordSendCodeCubit() : super(null);

  Future<void> forgetPasswordSendCode(ForgetPasswordSendCodeParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ForgetPasswordSendCodeModel>(
        CrudBaseParams(
          api: ApiEndpoints.forgetPasswordSendCode,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ForgetPasswordSendCodeModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Forget Password (send code)");
      },
    );
  }
}
