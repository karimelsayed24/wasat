
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/about_us_params.dart';
import '../models/about_us_model.dart';

class AboutUsCubit extends AsyncCubit<AboutUsModel?> {
  AboutUsCubit() : super(null);

  Future<void> aboutUs(AboutUsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<AboutUsModel>(
        CrudBaseParams(
          api: ApiEndpoints.aboutUs,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => AboutUsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ About Us");
      },
    );
  }
}
