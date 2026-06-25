
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/pay_booking_wallet_params.dart';
import '../models/pay_booking_wallet_model.dart';

class PayBookingWalletCubit extends AsyncCubit<PayBookingWalletModel?> {
  PayBookingWalletCubit() : super(null);

  Future<void> payBookingWallet(PayBookingWalletParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<PayBookingWalletModel>(
        CrudBaseParams(
          api: ApiEndpoints.payBookingWallet,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => PayBookingWalletModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Pay Booking (wallet)");
      },
    );
  }
}
