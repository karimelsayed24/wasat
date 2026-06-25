
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/provider_categories_params.dart';
import '../models/provider_categories_model.dart';

class ProviderCategoriesCubit extends AsyncCubit<ProviderCategoriesModel?> {
  ProviderCategoriesCubit() : super(null);

  Future<void> providerCategories(ProviderCategoriesParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ProviderCategoriesModel>(
        CrudBaseParams(
          api: ApiEndpoints.providerCategories,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ProviderCategoriesModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Provider Categories");
      },
    );
  }
}
