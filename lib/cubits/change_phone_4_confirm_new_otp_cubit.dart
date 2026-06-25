
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/change_phone4_confirm_new_otp_params.dart';
import '../models/change_phone4_confirm_new_otp_model.dart';

class ChangePhone4ConfirmNewOTPCubit extends AsyncCubit<ChangePhone4ConfirmNewOTPModel?> {
  ChangePhone4ConfirmNewOTPCubit() : super(null);

  Future<void> changePhone4ConfirmNewOTP(ChangePhone4ConfirmNewOTPParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ChangePhone4ConfirmNewOTPModel>(
        CrudBaseParams(
          api: ApiEndpoints.changePhone4ConfirmNewOTP,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ChangePhone4ConfirmNewOTPModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Change Phone (4 - confirm new OTP)");
      },
    );
  }
}
