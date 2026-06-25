
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/login_params.dart';
import '../models/login_model.dart';

class LoginCubit extends AsyncCubit<LoginModel?> {
  LoginCubit() : super(null);

  Future<void> login(LoginParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<LoginModel>(
        CrudBaseParams(
          api: ApiEndpoints.login,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => LoginModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Login");
      },
    );
  }
}
