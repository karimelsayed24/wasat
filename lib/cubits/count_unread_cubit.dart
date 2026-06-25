
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/count_unread_params.dart';
import '../models/count_unread_model.dart';

class CountUnreadCubit extends AsyncCubit<CountUnreadModel?> {
  CountUnreadCubit() : super(null);

  Future<void> countUnread(CountUnreadParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<CountUnreadModel>(
        CrudBaseParams(
          api: ApiEndpoints.countUnread,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => CountUnreadModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Count Unread");
      },
    );
  }
}
