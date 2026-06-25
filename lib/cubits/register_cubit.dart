
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/register_params.dart';
import '../models/register_model.dart';

class RegisterCubit extends AsyncCubit<RegisterModel?> {
  RegisterCubit() : super(null);

  Future<void> register(RegisterParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<RegisterModel>(
        CrudBaseParams(
          api: ApiEndpoints.register,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => RegisterModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Register");
      },
    );
  }
}
