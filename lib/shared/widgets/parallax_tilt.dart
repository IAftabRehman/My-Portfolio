import 'package:flutter/material.dart';

class ParallaxTilt extends StatefulWidget {
  final Widget child;
  final double sensitivity;

  const ParallaxTilt({
    super.key,
    required this.child,
    this.sensitivity = 20.0,
  });

  @override
  State<ParallaxTilt> createState() => _ParallaxTiltState();
}

class _ParallaxTiltState extends State<ParallaxTilt> {
  Offset _mousePosition = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) => setState(() => _mousePosition = event.localPosition),
      onExit: (event) => setState(() => _mousePosition = Offset.zero),
      onHover: (event) => setState(() => _mousePosition = event.localPosition),
      child: TweenAnimationBuilder<Offset>(
        tween: Tween(begin: Offset.zero, end: _mousePosition),
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        builder: (context, mousePos, child) {
          final box = context.findRenderObject() as RenderBox?;
          if (box == null) return widget.child;

          final center = box.size.center(Offset.zero);
          final diff = mousePos - center;
          
          // Calculate tilt
          final tiltX = (diff.dy / center.dy) / widget.sensitivity;
          final tiltY = -(diff.dx / center.dx) / widget.sensitivity;

          // Only apply tilt if mouse is inside or we are animating back to zero
          final isHovering = mousePos != Offset.zero;
          
          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // Perspective
              ..rotateX(isHovering ? tiltX : 0)
              ..rotateY(isHovering ? tiltY : 0),
            alignment: Alignment.center,
            child: widget.child,
          );
        },
      ),
    );
  }
}
