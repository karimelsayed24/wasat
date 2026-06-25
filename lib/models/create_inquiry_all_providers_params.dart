class CreateInquiryAllProvidersParams {
  final int category_id;
  final String title;
  final String description;
  final String target_type;

  CreateInquiryAllProvidersParams({
    required this.category_id,
    required this.title,
    required this.description,
    required this.target_type,
  });

  Map<String, dynamic> toJson() => {
    "category_id": category_id,
    "title": title,
    "description": description,
    "target_type": target_type,
  };
}
