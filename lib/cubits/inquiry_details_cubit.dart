
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/inquiry_details_params.dart';
import '../models/inquiry_details_model.dart';

class InquiryDetailsCubit extends AsyncCubit<InquiryDetailsModel?> {
  InquiryDetailsCubit() : super(null);

  Future<void> inquiryDetails(InquiryDetailsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<InquiryDetailsModel>(
        CrudBaseParams(
          api: ApiEndpoints.inquiryDetails,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => InquiryDetailsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Inquiry Details");
      },
    );
  }
}
