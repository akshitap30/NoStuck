import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color textColor;
  final bool outlined;
  final double? width;
  final Widget? icon;

  const PillButton({
    super.key,
    required this.label,
    this.onTap,
    this.backgroundColor = AppColors.primary,
    this.textColor = Colors.white,
    this.outlined = false,
    this.width,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final style = outlined
        ? OutlinedButton.styleFrom(
            foregroundColor: textColor,
            side: const BorderSide(color: AppColors.border, width: 1.5),
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            backgroundColor: AppColors.surface,
          )
        : ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: textColor,
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            elevation: 0,
          );

    Widget child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[icon!, const SizedBox(width: 8)],
        Text(
          label,
          style: AppTextStyles.button.copyWith(color: textColor),
        ),
      ],
    );

    Widget btn = outlined
        ? OutlinedButton(onPressed: onTap, style: style, child: child)
        : ElevatedButton(onPressed: onTap, style: style, child: child);

    if (width != null) {
      return SizedBox(width: width, child: btn);
    }
    return btn;
  }
}
