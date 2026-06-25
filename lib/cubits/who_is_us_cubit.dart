
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/who_is_us_params.dart';
import '../models/who_is_us_model.dart';

class WhoIsUsCubit extends AsyncCubit<WhoIsUsModel?> {
  WhoIsUsCubit() : super(null);

  Future<void> whoIsUs(WhoIsUsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<WhoIsUsModel>(
        CrudBaseParams(
          api: ApiEndpoints.whoIsUs,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => WhoIsUsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Who Is Us");
      },
    );
  }
}
