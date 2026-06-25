import '../src/core/shared/models/user_model.dart';

class AuthUserModel {
  final int id;
  final String name;
  final String image;
  final String countryCode;
  final String phone;
  final String code;
  final bool isNotify;
  final bool isBlocked;
  final bool isActive;
  final String token;

  AuthUserModel({
    required this.id,
    required this.name,
    required this.image,
    required this.countryCode,
    required this.phone,
    required this.code,
    required this.isNotify,
    required this.isBlocked,
    required this.isActive,
    required this.token,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) => AuthUserModel(
    id: json["id"] ?? 0,
    name: json["name"] ?? "",
    image: json["image"] ?? "",
    countryCode: json["country_code"]?.toString() ?? "",
    phone: json["phone"]?.toString() ?? "",
    code: json["code"]?.toString() ?? "",
    isNotify: json["is_notify"] ?? false,
    isBlocked: json["is_blocked"] ?? false,
    isActive: json["is_active"] ?? false,
    token: json["token"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "country_code": countryCode,
    "phone": phone,
    "code": code,
    "is_notify": isNotify,
    "is_blocked": isBlocked,
    "is_active": isActive,
    "token": token,
  };

  /// Maps the auth response user into the app's session [UserModel].
  UserModel toSessionUser() => UserModel(
    id: id.toString(),
    image: image,
    fullName: name,
    phoneNumber: phone,
    email: "",
    city: "",
    userType: 0,
    allowNotify: isNotify,
    token: token,
  );
}
