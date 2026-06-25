
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_cities_params.dart';
import '../models/list_cities_model.dart';

class ListCitiesCubit extends AsyncCubit<ListCitiesModel?> {
  ListCitiesCubit() : super(null);

  Future<void> listCities(ListCitiesParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListCitiesModel>(
        CrudBaseParams(
          api: ApiEndpoints.listCities,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListCitiesModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Cities");
      },
    );
  }
}
