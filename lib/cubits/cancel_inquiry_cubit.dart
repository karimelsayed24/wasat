
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/cancel_inquiry_params.dart';
import '../models/cancel_inquiry_model.dart';

class CancelInquiryCubit extends AsyncCubit<CancelInquiryModel?> {
  CancelInquiryCubit() : super(null);

  Future<void> cancelInquiry(CancelInquiryParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CancelInquiryModel>(
        CrudBaseParams(
          api: ApiEndpoints.cancelInquiry,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => CancelInquiryModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Cancel Inquiry");
      },
    );
  }
}
