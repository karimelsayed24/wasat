
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/about_params.dart';
import '../models/about_model.dart';

class AboutCubit extends AsyncCubit<AboutModel?> {
  AboutCubit() : super(null);

  Future<void> about(AboutParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<AboutModel>(
        CrudBaseParams(
          api: ApiEndpoints.about,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => AboutModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ About");
      },
    );
  }
}
