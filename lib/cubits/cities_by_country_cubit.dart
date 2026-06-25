
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/cities_by_country_params.dart';
import '../models/cities_by_country_model.dart';

class CitiesByCountryCubit extends AsyncCubit<CitiesByCountryModel?> {
  CitiesByCountryCubit() : super(null);

  Future<void> citiesByCountry(CitiesByCountryParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CitiesByCountryModel>(
        CrudBaseParams(
          api: ApiEndpoints.citiesByCountry,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => CitiesByCountryModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Cities By Country");
      },
    );
  }
}
