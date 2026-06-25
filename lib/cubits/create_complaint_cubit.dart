
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/create_complaint_params.dart';
import '../models/create_complaint_model.dart';

class CreateComplaintCubit extends AsyncCubit<CreateComplaintModel?> {
  CreateComplaintCubit() : super(null);

  Future<void> createComplaint(CreateComplaintParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CreateComplaintModel>(
        CrudBaseParams(
          api: ApiEndpoints.createComplaint,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => CreateComplaintModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Create Complaint");
      },
    );
  }
}
