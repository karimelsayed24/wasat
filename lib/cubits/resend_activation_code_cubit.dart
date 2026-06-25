
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/resend_activation_code_params.dart';
import '../models/resend_activation_code_model.dart';

class ResendActivationCodeCubit extends AsyncCubit<ResendActivationCodeModel?> {
  ResendActivationCodeCubit() : super(null);

  Future<void> resendActivationCode(ResendActivationCodeParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ResendActivationCodeModel>(
        CrudBaseParams(
          api: ApiEndpoints.resendActivationCode,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ResendActivationCodeModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Resend Activation Code");
      },
    );
  }
}
