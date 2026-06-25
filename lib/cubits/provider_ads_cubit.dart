
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/provider_ads_params.dart';
import '../models/provider_ads_model.dart';

class ProviderAdsCubit extends AsyncCubit<ProviderAdsModel?> {
  ProviderAdsCubit() : super(null);

  Future<void> providerAds(ProviderAdsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ProviderAdsModel>(
        CrudBaseParams(
          api: ApiEndpoints.providerAds,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ProviderAdsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Provider ads");
      },
    );
  }
}
