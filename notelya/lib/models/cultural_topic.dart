class CulturalTopic {
  final String id;
  final String title;
  final String location;
  final String description;
  final String introduction;
  final String history;
  final List<String> importantPoints;
  final String categoryId;
  final String categoryLabel;
  final String imageUrl;
  final String tag;
  final List<String> keywords;

  const CulturalTopic({
    required this.id,
    required this.title,
    required this.location,
    required this.description,
    required this.introduction,
    required this.history,
    required this.importantPoints,
    required this.categoryId,
    required this.categoryLabel,
    required this.imageUrl,
    required this.tag,
    this.keywords = const [],
  });
}
