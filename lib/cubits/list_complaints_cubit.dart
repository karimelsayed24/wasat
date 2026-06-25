
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_complaints_params.dart';
import '../models/list_complaints_model.dart';

class ListComplaintsCubit extends AsyncCubit<ListComplaintsModel?> {
  ListComplaintsCubit() : super(null);

  Future<void> listComplaints(ListComplaintsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListComplaintsModel>(
        CrudBaseParams(
          api: ApiEndpoints.listComplaints,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListComplaintsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Complaints");
      },
    );
  }
}
