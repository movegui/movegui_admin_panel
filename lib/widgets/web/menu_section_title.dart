import 'package:material_ui/material_ui.dart';

class MenuSectionTitle extends StatelessWidget {
  const MenuSectionTitle({
    super.key,
    required this.title,
    this.fontsize,
    this.color,
  });

  final String title;
  final double? fontsize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            color: color ?? theme.colorScheme.onSurfaceVariant,
            fontSize: fontsize ?? 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}
