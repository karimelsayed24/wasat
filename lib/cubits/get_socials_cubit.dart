
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/get_socials_params.dart';
import '../models/get_socials_model.dart';

class GetSocialsCubit extends AsyncCubit<GetSocialsModel?> {
  GetSocialsCubit() : super(null);

  Future<void> getSocials(GetSocialsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<GetSocialsModel>(
        CrudBaseParams(
          api: ApiEndpoints.getSocials,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => GetSocialsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Get Socials");
      },
    );
  }
}
