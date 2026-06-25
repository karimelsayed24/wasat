class UpdateProfileParams {
  final String name;

  UpdateProfileParams({
    required this.name,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
  };
}
