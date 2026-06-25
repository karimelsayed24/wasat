class AppIntroModel {
  final String title;
  final String description;
  final String image;

  AppIntroModel({
    required this.title,
    required this.description,
    required this.image,
  });

  factory AppIntroModel.initial() => AppIntroModel(
    title: 'placeholder title for skeleton loading state',
    description: 'placeholder description for skeleton loading state line',
    image: '',
  );

  factory AppIntroModel.fromJson(Map<String, dynamic> json) => AppIntroModel(
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    image: json['image'] ?? '',
  );
}
