
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/create_inquiry_all_providers_params.dart';
import '../models/create_inquiry_all_providers_model.dart';

class CreateInquiryAllProvidersCubit extends AsyncCubit<CreateInquiryAllProvidersModel?> {
  CreateInquiryAllProvidersCubit() : super(null);

  Future<void> createInquiryAllProviders(CreateInquiryAllProvidersParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CreateInquiryAllProvidersModel>(
        CrudBaseParams(
          api: ApiEndpoints.createInquiryAllProviders,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => CreateInquiryAllProvidersModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Create Inquiry (all providers)");
      },
    );
  }
}
