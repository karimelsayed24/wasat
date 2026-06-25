
import '../src/core/base_crud/code/domain/base_domain_imports.dart';
import '../src/core/base_crud/code/presentation/cubit/base_cubit/async_cubit.dart';
import '../endpoints/api_endpoints.dart';
import '../models/toggle_favorite_params.dart';
import '../models/toggle_favorite_model.dart';

class ToggleFavoriteCubit extends AsyncCubit<ToggleFavoriteModel?> {
  ToggleFavoriteCubit() : super(null);

  Future<void> toggleFavorite(ToggleFavoriteParams params) async {
    await executeAsync(
      operation: () => baseCrudUseCase<ToggleFavoriteModel>(
        CrudBaseParams(
          api: ApiEndpoints.toggleFavorite,
          httpRequestType: HttpRequestType.post,
          body: params.toJson(),
          mapper: (json) => ToggleFavoriteModel.fromJson(json),
        ),
      ),
      successEmitter: (data) {
        print("تم تنفيذ Toggle Favorite");
      },
    );
  }
}
