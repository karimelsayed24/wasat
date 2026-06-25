
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/change_phone1_verify_old_params.dart';
import '../models/change_phone1_verify_old_model.dart';

class ChangePhone1VerifyOldCubit extends AsyncCubit<ChangePhone1VerifyOldModel?> {
  ChangePhone1VerifyOldCubit() : super(null);

  Future<void> changePhone1VerifyOld(ChangePhone1VerifyOldParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ChangePhone1VerifyOldModel>(
        CrudBaseParams(
          api: ApiEndpoints.changePhone1VerifyOld,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ChangePhone1VerifyOldModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Change Phone (1 - verify old)");
      },
    );
  }
}
