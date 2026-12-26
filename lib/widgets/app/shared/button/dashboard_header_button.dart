import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';

class DashboardHeaderButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final double? width;
  final double height;
  final Color? color;
  final double borderRadius;
  final double? fontsize;

  const DashboardHeaderButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.width,
    this.height = WidgetConstants.dahboardButtonHeight,
    this.color,
    this.borderRadius = 10,
    this.fontsize,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).primaryColor;

    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: effectiveColor,
          backgroundColor: Theme.of(context).cardColor,
          side: BorderSide(color: effectiveColor.withValues(alpha: 0.35)),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        icon: icon != null
            ? Icon(icon, size: 18, color: effectiveColor)
            : const SizedBox.shrink(),
        label: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: effectiveColor,
            fontSize: fontsize,
          ),
        ),
      ),
    );
  }
}
