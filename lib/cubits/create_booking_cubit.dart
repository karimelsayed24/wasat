
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/create_booking_params.dart';
import '../models/create_booking_model.dart';

class CreateBookingCubit extends AsyncCubit<CreateBookingModel?> {
  CreateBookingCubit() : super(null);

  Future<void> createBooking(CreateBookingParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CreateBookingModel>(
        CrudBaseParams(
          api: ApiEndpoints.createBooking,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => CreateBookingModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Create Booking");
      },
    );
  }
}
