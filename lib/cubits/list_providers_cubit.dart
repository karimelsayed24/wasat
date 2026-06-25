
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_providers_params.dart';
import '../models/list_providers_model.dart';

class ListProvidersCubit extends AsyncCubit<ListProvidersModel?> {
  ListProvidersCubit() : super(null);

  Future<void> listProviders(ListProvidersParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListProvidersModel>(
        CrudBaseParams(
          api: ApiEndpoints.listProviders,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListProvidersModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Providers");
      },
    );
  }
}
