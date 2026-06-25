
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/is_production_params.dart';
import '../models/is_production_model.dart';

class IsProductionCubit extends AsyncCubit<IsProductionModel?> {
  IsProductionCubit() : super(null);

  Future<void> isProduction(IsProductionParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<IsProductionModel>(
        CrudBaseParams(
          api: ApiEndpoints.isProduction,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => IsProductionModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Is Production");
      },
    );
  }
}
