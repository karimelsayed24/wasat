
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/socials_params.dart';
import '../models/socials_model.dart';

class SocialsCubit extends AsyncCubit<SocialsModel?> {
  SocialsCubit() : super(null);

  Future<void> socials(SocialsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<SocialsModel>(
        CrudBaseParams(
          api: ApiEndpoints.socials,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => SocialsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Socials");
      },
    );
  }
}
