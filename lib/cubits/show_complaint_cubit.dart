
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/show_complaint_params.dart';
import '../models/show_complaint_model.dart';

class ShowComplaintCubit extends AsyncCubit<ShowComplaintModel?> {
  ShowComplaintCubit() : super(null);

  Future<void> showComplaint(ShowComplaintParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ShowComplaintModel>(
        CrudBaseParams(
          api: ApiEndpoints.showComplaint,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ShowComplaintModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Show Complaint");
      },
    );
  }
}
