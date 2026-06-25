
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/create_inquiry_nearest_params.dart';
import '../models/create_inquiry_nearest_model.dart';

class CreateInquiryNearestCubit extends AsyncCubit<CreateInquiryNearestModel?> {
  CreateInquiryNearestCubit() : super(null);

  Future<void> createInquiryNearest(CreateInquiryNearestParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CreateInquiryNearestModel>(
        CrudBaseParams(
          api: ApiEndpoints.createInquiryNearest,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => CreateInquiryNearestModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Create Inquiry (nearest)");
      },
    );
  }
}
