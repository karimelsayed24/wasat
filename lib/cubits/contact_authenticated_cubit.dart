
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/contact_authenticated_params.dart';
import '../models/contact_authenticated_model.dart';

class ContactAuthenticatedCubit extends AsyncCubit<ContactAuthenticatedModel?> {
  ContactAuthenticatedCubit() : super(null);

  Future<void> contactAuthenticated(ContactAuthenticatedParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ContactAuthenticatedModel>(
        CrudBaseParams(
          api: ApiEndpoints.contactAuthenticated,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ContactAuthenticatedModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Contact (authenticated)");
      },
    );
  }
}
