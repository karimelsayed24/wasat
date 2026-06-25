
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_countries_params.dart';
import '../models/list_countries_model.dart';

class ListCountriesCubit extends AsyncCubit<ListCountriesModel?> {
  ListCountriesCubit() : super(null);

  Future<void> listCountries(ListCountriesParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListCountriesModel>(
        CrudBaseParams(
          api: ApiEndpoints.listCountries,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListCountriesModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Countries");
      },
    );
  }
}
