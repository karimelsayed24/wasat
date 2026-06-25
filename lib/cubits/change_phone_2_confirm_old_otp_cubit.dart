
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/change_phone2_confirm_old_otp_params.dart';
import '../models/change_phone2_confirm_old_otp_model.dart';

class ChangePhone2ConfirmOldOTPCubit extends AsyncCubit<ChangePhone2ConfirmOldOTPModel?> {
  ChangePhone2ConfirmOldOTPCubit() : super(null);

  Future<void> changePhone2ConfirmOldOTP(ChangePhone2ConfirmOldOTPParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ChangePhone2ConfirmOldOTPModel>(
        CrudBaseParams(
          api: ApiEndpoints.changePhone2ConfirmOldOTP,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ChangePhone2ConfirmOldOTPModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Change Phone (2 - confirm old OTP)");
      },
    );
  }
}
