
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/browse_ads_params.dart';
import '../models/browse_ads_model.dart';

class BrowseAdsCubit extends AsyncCubit<BrowseAdsModel?> {
  BrowseAdsCubit() : super(null);

  Future<void> browseAds(BrowseAdsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<BrowseAdsModel>(
        CrudBaseParams(
          api: ApiEndpoints.browseAds,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => BrowseAdsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Browse Ads");
      },
    );
  }
}
