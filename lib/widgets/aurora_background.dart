import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AuroraBackground extends StatelessWidget {
  const AuroraBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      const Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: AppColors.midnight))),
      Positioned(
        top: -120, left: -80,
        child: _Blob(color: AppColors.accent.withOpacity(0.35), size: 320)),
      Positioned(
        bottom: -140, right: -100,
        child: _Blob(color: AppColors.accentCyan.withOpacity(0.25), size: 360)),
      child,
    ]);
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size});
  final Color color;
  final double size;
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withOpacity(0)])),
      ),
    );
  }
}