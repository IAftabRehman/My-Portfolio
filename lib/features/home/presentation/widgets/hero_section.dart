import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_assets.dart';

import '../../../../shared/widgets/parallax_tilt.dart';
import '../../../../shared/widgets/animated_button.dart';
import '../../../../core/utils/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      child: context.responsiveValue(
        mobile: const _MobileHero(),
        desktop: const _DesktopHero(),
      ),
    );
  }
}

class _DesktopHero extends StatelessWidget {
  const _DesktopHero();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppStrings.welcomeMessage,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const Gap(16),
              Text(
                "I'm ${AppStrings.appName}",
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 64,
                      height: 1.1,
                    ),
              ),
              const Gap(16),
              Text(
                AppStrings.role,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                    ),
              ),
              const Gap(32),
              Row(
                children: [
                  AnimatedButton(
                    text: AppStrings.navProjects,
                    onTap: () {}, // TODO: Scroll to projects
                    icon: Icons.work_outline,
                  ),
                  const Gap(16),
                  AnimatedButton(
                    text: AppStrings.navContact,
                    onTap: () {}, // TODO: Scroll to contact
                    icon: Icons.mail_outline,
                  ),
                ],
              ),
            ],
          ),
        ),
        const Expanded(
          flex: 4,
          child: Center(
            child: ParallaxTilt(
              child: CircleAvatar(
                radius: 180,
                backgroundImage: AssetImage(AppAssets.profileImage),
                // Placeholder if asset missing
                backgroundColor: Colors.transparent, 
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MobileHero extends StatelessWidget {
  const _MobileHero();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const ParallaxTilt(
          child: CircleAvatar(
            radius: 120,
            backgroundImage: AssetImage(AppAssets.profileImage),
          ),
        ),
        const Gap(32),
        Text(
          AppStrings.welcomeMessage,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).primaryColor,
              ),
        ),
        const Gap(8),
        Text(
          "I'm ${AppStrings.appName}",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const Gap(8),
        Text(
          AppStrings.role,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.secondary,
              ),
        ),
        const Gap(32),
        Column(
          children: [
            AnimatedButton(
              text: AppStrings.navProjects,
              onTap: () {},
              icon: Icons.work_outline,
            ),
            const Gap(16),
            AnimatedButton(
              text: AppStrings.navContact,
              onTap: () {},
              icon: Icons.mail_outline,
            ),
          ],
        ),
      ],
    );
  }
}
