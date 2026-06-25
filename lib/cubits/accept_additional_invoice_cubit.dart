
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/accept_additional_invoice_params.dart';
import '../models/accept_additional_invoice_model.dart';

class AcceptAdditionalInvoiceCubit extends AsyncCubit<AcceptAdditionalInvoiceModel?> {
  AcceptAdditionalInvoiceCubit() : super(null);

  Future<void> acceptAdditionalInvoice(AcceptAdditionalInvoiceParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<AcceptAdditionalInvoiceModel>(
        CrudBaseParams(
          api: ApiEndpoints.acceptAdditionalInvoice,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => AcceptAdditionalInvoiceModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Accept Additional Invoice");
      },
    );
  }
}
