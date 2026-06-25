
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/get_wallet_params.dart';
import '../models/get_wallet_model.dart';

class GetWalletCubit extends AsyncCubit<GetWalletModel?> {
  GetWalletCubit() : super(null);

  Future<void> getWallet(GetWalletParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<GetWalletModel>(
        CrudBaseParams(
          api: ApiEndpoints.getWallet,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => GetWalletModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Get Wallet");
      },
    );
  }
}
