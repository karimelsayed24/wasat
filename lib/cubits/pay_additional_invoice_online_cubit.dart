
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/pay_additional_invoice_online_params.dart';
import '../models/pay_additional_invoice_online_model.dart';

class PayAdditionalInvoiceOnlineCubit extends AsyncCubit<PayAdditionalInvoiceOnlineModel?> {
  PayAdditionalInvoiceOnlineCubit() : super(null);

  Future<void> payAdditionalInvoiceOnline(PayAdditionalInvoiceOnlineParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<PayAdditionalInvoiceOnlineModel>(
        CrudBaseParams(
          api: ApiEndpoints.payAdditionalInvoiceOnline,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => PayAdditionalInvoiceOnlineModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Pay Additional Invoice (online)");
      },
    );
  }
}
