
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/get_main_params.dart';
import '../models/get_main_model.dart';

class GetMainCubit extends AsyncCubit<GetMainModel?> {
  GetMainCubit() : super(null);

  Future<void> getMain(GetMainParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<GetMainModel>(
        CrudBaseParams(
          api: ApiEndpoints.getMain,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => GetMainModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Get Main");
      },
    );
  }
}
