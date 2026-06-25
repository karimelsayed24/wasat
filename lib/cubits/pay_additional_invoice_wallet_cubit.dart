
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/pay_additional_invoice_wallet_params.dart';
import '../models/pay_additional_invoice_wallet_model.dart';

class PayAdditionalInvoiceWalletCubit extends AsyncCubit<PayAdditionalInvoiceWalletModel?> {
  PayAdditionalInvoiceWalletCubit() : super(null);

  Future<void> payAdditionalInvoiceWallet(PayAdditionalInvoiceWalletParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<PayAdditionalInvoiceWalletModel>(
        CrudBaseParams(
          api: ApiEndpoints.payAdditionalInvoiceWallet,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => PayAdditionalInvoiceWalletModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Pay Additional Invoice (wallet)");
      },
    );
  }
}
