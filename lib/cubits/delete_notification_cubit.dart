
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/delete_notification_params.dart';
import '../models/delete_notification_model.dart';

class DeleteNotificationCubit extends AsyncCubit<DeleteNotificationModel?> {
  DeleteNotificationCubit() : super(null);

  Future<void> deleteNotification(DeleteNotificationParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<DeleteNotificationModel>(
        CrudBaseParams(
          api: ApiEndpoints.deleteNotification,
          httpRequestType: HttpRequestType.delete,
          body: params.toJson(),
          mapper: (json) => DeleteNotificationModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Delete Notification");
      },
    );
  }
}
