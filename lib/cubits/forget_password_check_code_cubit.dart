
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/forget_password_check_code_params.dart';
import '../models/forget_password_check_code_model.dart';

class ForgetPasswordCheckCodeCubit extends AsyncCubit<ForgetPasswordCheckCodeModel?> {
  ForgetPasswordCheckCodeCubit() : super(null);

  Future<void> forgetPasswordCheckCode(ForgetPasswordCheckCodeParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ForgetPasswordCheckCodeModel>(
        CrudBaseParams(
          api: ApiEndpoints.forgetPasswordCheckCode,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ForgetPasswordCheckCodeModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Forget Password (check code)");
      },
    );
  }
}
