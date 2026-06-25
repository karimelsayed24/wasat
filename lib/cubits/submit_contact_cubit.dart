
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/submit_contact_params.dart';
import '../models/submit_contact_model.dart';

class SubmitContactCubit extends AsyncCubit<SubmitContactModel?> {
  SubmitContactCubit() : super(null);

  Future<void> submitContact(SubmitContactParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<SubmitContactModel>(
        CrudBaseParams(
          api: ApiEndpoints.submitContact,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => SubmitContactModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Submit Contact");
      },
    );
  }
}
