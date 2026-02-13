import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

import '../../../../shared/widgets/glass_card.dart';

class SkillsCloud extends StatelessWidget {
  const SkillsCloud({super.key});

  final List<String> skills = const [
    'Flutter',
    'Dart',
    'Firebase',
    'Gemini API',
    'Riverpod',
    'Clean Architecture',
    'UI/UX Design',
    'REST APIs',
    'Git',
    'CI/CD',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Tech Stack',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const Gap(32),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: skills.asMap().entries.map((entry) {
            final index = entry.key;
            final skill = entry.value;
            
            return _SkillBubble(
              label: skill,
              delay: (index * 100).ms,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SkillBubble extends StatefulWidget {
  final String label;
  final Duration delay;

  const _SkillBubble({
    required this.label,
    required this.delay,
  });

  @override
  State<_SkillBubble> createState() => _SkillBubbleState();
}

class _SkillBubbleState extends State<_SkillBubble> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: 3.seconds,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final offset = (widget.delay.inMilliseconds % 2 == 0)
            ? Offset(0, 4 * _controller.value) 
            : Offset(0, -4 * _controller.value);

        return Transform.translate(
          offset: offset,
          child: child,
        );
      },
      child: GlassCard(
        borderRadius: BorderRadius.circular(50),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Text(
          widget.label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
      ).animate().fadeIn(delay: widget.delay).scale(duration: 400.ms),
    );
  }
}
