
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/booking_details_params.dart';
import '../models/booking_details_model.dart';

class BookingDetailsCubit extends AsyncCubit<BookingDetailsModel?> {
  BookingDetailsCubit() : super(null);

  Future<void> bookingDetails(BookingDetailsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<BookingDetailsModel>(
        CrudBaseParams(
          api: ApiEndpoints.bookingDetails,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => BookingDetailsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Booking Details");
      },
    );
  }
}
