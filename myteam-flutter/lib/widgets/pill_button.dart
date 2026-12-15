import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Rounded outlined button used for "contact us" links.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = AppColors.white,
    this.hoverForeground = AppColors.midnightGreen,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final Color hoverForeground;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(153, 48)),
        padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 32)),
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        side: WidgetStatePropertyAll(BorderSide(color: color, width: 2)),
        textStyle: const WidgetStatePropertyAll(AppTextStyles.body1),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.hovered) || states.contains(WidgetState.pressed) ? color : null,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.hovered) || states.contains(WidgetState.pressed) ? hoverForeground : color,
        ),
      ),
      child: Text(label),
    );
  }
}
