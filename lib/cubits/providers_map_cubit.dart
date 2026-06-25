
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/providers_map_params.dart';
import '../models/providers_map_model.dart';

class ProvidersMapCubit extends AsyncCubit<ProvidersMapModel?> {
  ProvidersMapCubit() : super(null);

  Future<void> providersMap(ProvidersMapParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ProvidersMapModel>(
        CrudBaseParams(
          api: ApiEndpoints.providersMap,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ProvidersMapModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Providers Map");
      },
    );
  }
}
