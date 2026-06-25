
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/provider_rates_params.dart';
import '../models/provider_rates_model.dart';

class ProviderRatesCubit extends AsyncCubit<ProviderRatesModel?> {
  ProviderRatesCubit() : super(null);

  Future<void> providerRates(ProviderRatesParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ProviderRatesModel>(
        CrudBaseParams(
          api: ApiEndpoints.providerRates,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ProviderRatesModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Provider Rates");
      },
    );
  }
}
