
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_bookings_current_params.dart';
import '../models/list_bookings_current_model.dart';

class ListBookingsCurrentCubit extends AsyncCubit<ListBookingsCurrentModel?> {
  ListBookingsCurrentCubit() : super(null);

  Future<void> listBookingsCurrent(ListBookingsCurrentParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListBookingsCurrentModel>(
        CrudBaseParams(
          api: ApiEndpoints.listBookingsCurrent,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListBookingsCurrentModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Bookings (current)");
      },
    );
  }
}
