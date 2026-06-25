
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/provider_date_time_slots_params.dart';
import '../models/provider_date_time_slots_model.dart';

class ProviderDateTimeSlotsCubit extends AsyncCubit<ProviderDateTimeSlotsModel?> {
  ProviderDateTimeSlotsCubit() : super(null);

  Future<void> providerDateTimeSlots(ProviderDateTimeSlotsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ProviderDateTimeSlotsModel>(
        CrudBaseParams(
          api: ApiEndpoints.providerDateTimeSlots,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ProviderDateTimeSlotsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Provider date time slots");
      },
    );
  }
}
