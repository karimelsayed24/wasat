
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/change_phone3_send_new_number_otp_params.dart';
import '../models/change_phone3_send_new_number_otp_model.dart';

class ChangePhone3SendNewNumberOTPCubit extends AsyncCubit<ChangePhone3SendNewNumberOTPModel?> {
  ChangePhone3SendNewNumberOTPCubit() : super(null);

  Future<void> changePhone3SendNewNumberOTP(ChangePhone3SendNewNumberOTPParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ChangePhone3SendNewNumberOTPModel>(
        CrudBaseParams(
          api: ApiEndpoints.changePhone3SendNewNumberOTP,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ChangePhone3SendNewNumberOTPModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Change Phone (3 - send new number OTP)");
      },
    );
  }
}
