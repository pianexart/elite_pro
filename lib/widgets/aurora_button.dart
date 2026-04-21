import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

enum AuroraButtonStyle { aurora, elite, ghost, danger }

class AuroraButton extends StatefulWidget {
  const AuroraButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.fullWidth = true,
    this.style = AuroraButtonStyle.aurora,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool loading;
  final bool fullWidth;
  final AuroraButtonStyle style;

  @override
  State<AuroraButton> createState() => _AuroraButtonState();
}

class _AuroraButtonState extends State<AuroraButton> {
  bool _pressed = false;

  (Gradient?, Color?, List<BoxShadow>) _decor() {
    switch (widget.style) {
      case AuroraButtonStyle.aurora:
        return (AppColors.aurora, null, AppShadows.glowViolet);
      case AuroraButtonStyle.elite:
        return (AppColors.elite, null, AppShadows.glowGold);
      case AuroraButtonStyle.danger:
        return (null, AppColors.danger, const []);
      case AuroraButtonStyle.ghost:
        return (null, AppColors.bgElevated, const []);
    }
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.loading;
    final (gradient, color, shadow) = _decor();
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp:   (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: enabled ? () {
        HapticFeedback.lightImpact();
        widget.onPressed!();
      } : null,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: enabled ? 1 : 0.5,
          duration: const Duration(milliseconds: 200),
          child: Container(
            width: widget.fullWidth ? double.infinity : null,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              gradient: gradient, color: color,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              boxShadow: enabled ? shadow : const [],
              border: widget.style == AuroraButtonStyle.ghost
                ? Border.all(color: AppColors.borderSoft) : null),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.loading)
                  const SizedBox(width: 18, height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2, color: Colors.white))
                else if (widget.icon != null) ...[
                  Icon(widget.icon, size: 20, color: Colors.white),
                  const SizedBox(width: 10),
                ],
                Text(widget.label,
                  style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600,
                    fontSize: 15, letterSpacing: 0.3)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}