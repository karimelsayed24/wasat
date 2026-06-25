
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/cancel_booking_params.dart';
import '../models/cancel_booking_model.dart';

class CancelBookingCubit extends AsyncCubit<CancelBookingModel?> {
  CancelBookingCubit() : super(null);

  Future<void> cancelBooking(CancelBookingParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CancelBookingModel>(
        CrudBaseParams(
          api: ApiEndpoints.cancelBooking,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => CancelBookingModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Cancel Booking");
      },
    );
  }
}
