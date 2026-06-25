
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_transactions_params.dart';
import '../models/list_transactions_model.dart';

class ListTransactionsCubit extends AsyncCubit<ListTransactionsModel?> {
  ListTransactionsCubit() : super(null);

  Future<void> listTransactions(ListTransactionsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListTransactionsModel>(
        CrudBaseParams(
          api: ApiEndpoints.listTransactions,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListTransactionsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Transactions");
      },
    );
  }
}
