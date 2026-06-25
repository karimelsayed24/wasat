
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/pay_booking_online_my_fatoorah_params.dart';
import '../models/pay_booking_online_my_fatoorah_model.dart';

class PayBookingOnlineMyFatoorahCubit extends AsyncCubit<PayBookingOnlineMyFatoorahModel?> {
  PayBookingOnlineMyFatoorahCubit() : super(null);

  Future<void> payBookingOnlineMyFatoorah(PayBookingOnlineMyFatoorahParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<PayBookingOnlineMyFatoorahModel>(
        CrudBaseParams(
          api: ApiEndpoints.payBookingOnlineMyFatoorah,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => PayBookingOnlineMyFatoorahModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Pay Booking (online MyFatoorah)");
      },
    );
  }
}
