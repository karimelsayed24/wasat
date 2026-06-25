
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/charge_wallet_online_params.dart';
import '../models/charge_wallet_online_model.dart';

class ChargeWalletOnlineCubit extends AsyncCubit<ChargeWalletOnlineModel?> {
  ChargeWalletOnlineCubit() : super(null);

  Future<void> chargeWalletOnline(ChargeWalletOnlineParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ChargeWalletOnlineModel>(
        CrudBaseParams(
          api: ApiEndpoints.chargeWalletOnline,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ChargeWalletOnlineModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Charge Wallet (online)");
      },
    );
  }
}
