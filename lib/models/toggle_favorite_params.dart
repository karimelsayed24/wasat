class ToggleFavoriteParams {
  final int provider_id;

  ToggleFavoriteParams({
    required this.provider_id,
  });

  Map<String, dynamic> toJson() => {
    "provider_id": provider_id,
  };
}
