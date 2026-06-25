
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/reject_additional_invoice_params.dart';
import '../models/reject_additional_invoice_model.dart';

class RejectAdditionalInvoiceCubit extends AsyncCubit<RejectAdditionalInvoiceModel?> {
  RejectAdditionalInvoiceCubit() : super(null);

  Future<void> rejectAdditionalInvoice(RejectAdditionalInvoiceParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<RejectAdditionalInvoiceModel>(
        CrudBaseParams(
          api: ApiEndpoints.rejectAdditionalInvoice,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => RejectAdditionalInvoiceModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Reject Additional Invoice");
      },
    );
  }
}
