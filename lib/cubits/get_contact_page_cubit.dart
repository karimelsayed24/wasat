
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/get_contact_page_params.dart';
import '../models/get_contact_page_model.dart';

class GetContactPageCubit extends AsyncCubit<GetContactPageModel?> {
  GetContactPageCubit() : super(null);

  Future<void> getContactPage(GetContactPageParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<GetContactPageModel>(
        CrudBaseParams(
          api: ApiEndpoints.getContactPage,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => GetContactPageModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Get Contact Page");
      },
    );
  }
}
