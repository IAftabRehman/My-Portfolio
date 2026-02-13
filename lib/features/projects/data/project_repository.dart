import '../domain/project_model.dart';

import '../../../../core/constants/app_assets.dart';

class ProjectRepository {
  Future<List<ProjectModel>> fetchProjects() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    return [
      const ProjectModel(
        id: '1',
        title: 'Online Hub',
        description: 'E-commerce platform with community features defined for modern retail.',
        imageUrl: AppAssets.projectPlaceholder,
        tags: ['Flutter', 'Firebase', 'Stripe'],
        isFeatured: true,
      ),
      const ProjectModel(
        id: '2',
        title: 'Heavy Machinery Rental',
        description: 'Logistic logic & Map integration for heavy equipment rental services.',
        imageUrl: AppAssets.projectPlaceholder,
        tags: ['Flutter', 'Google Maps', 'Backend'],
        isFeatured: true,
      ),
      const ProjectModel(
        id: '3',
        title: 'Auto-Answering App',
        description: 'Background services & Gemini AI integration for automated responses.',
        imageUrl: AppAssets.projectPlaceholder,
        tags: ['Android Native', 'AI', 'Background Service'],
        isFeatured: false,
      ),
    ];
  }
}
