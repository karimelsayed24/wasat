class ContactAuthenticatedParams {
  final String message;

  ContactAuthenticatedParams({
    required this.message,
  });

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}
