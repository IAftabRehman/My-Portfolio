import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../../../projects/domain/project_model.dart';
import '../../../projects/presentation/providers/project_provider.dart';

class BentoGrid extends ConsumerWidget {
  const BentoGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectsAsync = ref.watch(projectsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.projectsTitle,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const Gap(32),
        projectsAsync.when(
          data: (projects) => context.responsiveValue(
            mobile: _MobileGrid(projects: projects),
            desktop: _DesktopGrid(projects: projects),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ],
    );
  }
}

class _DesktopGrid extends StatelessWidget {
  final List<ProjectModel> projects;

  const _DesktopGrid({required this.projects});

  @override
  Widget build(BuildContext context) {
    return StaggeredGrid.count(
      crossAxisCount: 3,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: projects.map((project) {
        // Example logic: First item spans 2x2, others 1x1 or 1x2 based on index
        final isLarge = project.isFeatured; 
        
        return StaggeredGridTile.count(
          crossAxisCellCount: isLarge ? 2 : 1,
          mainAxisCellCount: isLarge ? 2 : 1,
          child: _ProjectCard(project: project),
        );
      }).toList(),
    );
  }
}

class _MobileGrid extends StatelessWidget {
  final List<ProjectModel> projects;

  const _MobileGrid({required this.projects});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: projects
          .map((project) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: _ProjectCard(project: project),
                ),
              ))
          .toList(),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const _ProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image (Placeholder for now)
          Image.asset(
            project.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: Colors.white10),
          ),
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.transparent,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Gap(8),
                Text(
                  project.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const Gap(16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: project.tags
                      .map((tag) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              tag,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(color: Colors.white),
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
