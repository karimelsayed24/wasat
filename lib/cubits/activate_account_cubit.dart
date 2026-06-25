
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/activate_account_params.dart';
import '../models/activate_account_model.dart';

class ActivateAccountCubit extends AsyncCubit<ActivateAccountModel?> {
  ActivateAccountCubit() : super(null);

  Future<void> activateAccount(ActivateAccountParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ActivateAccountModel>(
        CrudBaseParams(
          api: ApiEndpoints.activateAccount,
          httpRequestType: HttpRequestType.put,
          body: params.toJson(),
          mapper: (json) => ActivateAccountModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Activate Account");
      },
    );
  }
}
