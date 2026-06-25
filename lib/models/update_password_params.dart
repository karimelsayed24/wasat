class UpdatePasswordParams {
  final String old_password;
  final String password;

  UpdatePasswordParams({
    required this.old_password,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "old_password": old_password,
    "password": password,
  };
}
