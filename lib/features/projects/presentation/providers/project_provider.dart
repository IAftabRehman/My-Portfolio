import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/project_model.dart';
import '../../data/project_repository.dart';

final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepository();
});

final projectsProvider = AsyncNotifierProvider<Projects, List<ProjectModel>>(() {
  return Projects();
});

class Projects extends AsyncNotifier<List<ProjectModel>> {
  @override
  FutureOr<List<ProjectModel>> build() async {
    return ref.read(projectRepositoryProvider).fetchProjects();
  }
}
