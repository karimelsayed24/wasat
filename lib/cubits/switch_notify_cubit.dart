
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/switch_notify_params.dart';
import '../models/switch_notify_model.dart';

class SwitchNotifyCubit extends AsyncCubit<SwitchNotifyModel?> {
  SwitchNotifyCubit() : super(null);

  Future<void> switchNotify(SwitchNotifyParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<SwitchNotifyModel>(
        CrudBaseParams(
          api: ApiEndpoints.switchNotify,
          httpRequestType: HttpRequestType.patch,
          body: params.toJson(),
          mapper: (json) => SwitchNotifyModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Switch Notify");
      },
    );
  }
}
