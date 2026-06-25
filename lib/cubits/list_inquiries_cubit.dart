
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_inquiries_params.dart';
import '../models/list_inquiries_model.dart';

class ListInquiriesCubit extends AsyncCubit<ListInquiriesModel?> {
  ListInquiriesCubit() : super(null);

  Future<void> listInquiries(ListInquiriesParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListInquiriesModel>(
        CrudBaseParams(
          api: ApiEndpoints.listInquiries,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListInquiriesModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Inquiries");
      },
    );
  }
}
