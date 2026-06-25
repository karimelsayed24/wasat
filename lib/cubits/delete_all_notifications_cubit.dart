
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/delete_all_notifications_params.dart';
import '../models/delete_all_notifications_model.dart';

class DeleteAllNotificationsCubit extends AsyncCubit<DeleteAllNotificationsModel?> {
  DeleteAllNotificationsCubit() : super(null);

  Future<void> deleteAllNotifications(DeleteAllNotificationsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<DeleteAllNotificationsModel>(
        CrudBaseParams(
          api: ApiEndpoints.deleteAllNotifications,
          httpRequestType: HttpRequestType.delete,
          body: params.toJson(),
          mapper: (json) => DeleteAllNotificationsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Delete All Notifications");
      },
    );
  }
}
