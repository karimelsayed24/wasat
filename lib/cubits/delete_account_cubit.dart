
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/delete_account_params.dart';
import '../models/delete_account_model.dart';

class DeleteAccountCubit extends AsyncCubit<DeleteAccountModel?> {
  DeleteAccountCubit() : super(null);

  Future<void> deleteAccount(DeleteAccountParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<DeleteAccountModel>(
        CrudBaseParams(
          api: ApiEndpoints.deleteAccount,
          httpRequestType: HttpRequestType.delete,
          body: params.toJson(),
          mapper: (json) => DeleteAccountModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Delete Account");
      },
    );
  }
}
