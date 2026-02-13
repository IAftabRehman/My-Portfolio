class ProjectModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<String> tags;
  final String? link;
  final bool isFeatured;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.tags,
    this.link,
    this.isFeatured = false,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      tags: List<String>.from(json['tags'] as List),
      link: json['link'] as String?,
      isFeatured: json['isFeatured'] as bool? ?? false,
    );
  }
}
