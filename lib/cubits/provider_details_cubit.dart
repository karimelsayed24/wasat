
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/provider_details_params.dart';
import '../models/provider_details_model.dart';

class ProviderDetailsCubit extends AsyncCubit<ProviderDetailsModel?> {
  ProviderDetailsCubit() : super(null);

  Future<void> providerDetails(ProviderDetailsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ProviderDetailsModel>(
        CrudBaseParams(
          api: ApiEndpoints.providerDetails,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ProviderDetailsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Provider Details");
      },
    );
  }
}
