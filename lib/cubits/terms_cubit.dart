
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/terms_params.dart';
import '../models/terms_model.dart';

class TermsCubit extends AsyncCubit<TermsModel?> {
  TermsCubit() : super(null);

  Future<void> terms(TermsParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<TermsModel>(
        CrudBaseParams(
          api: ApiEndpoints.terms,
          httpRequestType: HttpRequestType.get,
          body: params.toJson(),
          mapper: (json) => TermsModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Terms");
      },
    );
  }
}
