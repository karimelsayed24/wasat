
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/list_notifications_params.dart';
import '../models/list_notifications_model.dart';

class ListNotificationsCubit extends AsyncCubit<ListNotificationsModel?> {
  ListNotificationsCubit() : super(null);

  Future<void> listNotifications(ListNotificationsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ListNotificationsModel>(
        CrudBaseParams(
          api: ApiEndpoints.listNotifications,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => ListNotificationsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ List Notifications");
      },
    );
  }
}
