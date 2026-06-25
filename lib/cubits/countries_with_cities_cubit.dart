
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/countries_with_cities_params.dart';
import '../models/countries_with_cities_model.dart';

class CountriesWithCitiesCubit extends AsyncCubit<CountriesWithCitiesModel?> {
  CountriesWithCitiesCubit() : super(null);

  Future<void> countriesWithCities(CountriesWithCitiesParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CountriesWithCitiesModel>(
        CrudBaseParams(
          api: ApiEndpoints.countriesWithCities,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => CountriesWithCitiesModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Countries With Cities");
      },
    );
  }
}
