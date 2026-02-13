import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../features/settings/presentation/providers/theme_provider.dart';
import '../widgets/hero_section.dart';
import '../widgets/skills_cloud.dart';
import '../widgets/bento_grid.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeNotifierProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'AUR',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              ref.read(themeNotifierProvider.notifier).toggleTheme();
            },
          ),
          const Gap(16),
        ],
      ),
      body: Stack(
        children: [
          // Background Gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: themeMode == ThemeMode.dark
                      ? [
                          AppColors.darkBackground,
                          Color.lerp(
                              AppColors.darkBackground, AppColors.neonPurple, 0.2)!
                        ]
                      : [
                          AppColors.lightBackground,
                          AppColors.pastelBlue.withOpacity(0.3)
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          // Content
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              const SliverToBoxAdapter(child: Gap(kToolbarHeight)),
              const SliverToBoxAdapter(child: HeroSection()),
              const SliverToBoxAdapter(child: Gap(60)),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: const SliverToBoxAdapter(child: SkillsCloud()),
              ),
              const SliverToBoxAdapter(child: Gap(60)),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: const SliverToBoxAdapter(child: BentoGrid()),
              ),
              const SliverToBoxAdapter(child: Gap(100)),
            ],
          ),
        ],
      ),
    );
  }
}
