import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movegui_admin_panel/widgets/util/section_container_widget.dart';

class DashBordCards extends ConsumerWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget child;
  final Widget? trailing;
  final bool centerTitle;

  const DashBordCards({
    required this.title,
    required this.icon,
    required this.child,
    this.trailing,
    this.subtitle,
    this.centerTitle = false,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titleStyle = Theme.of(context).textTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.w700,
      color: Theme.of(context).primaryColor,
    );

    final subtitleStyle = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600);

    Widget headerContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 21),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: centerTitle
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              Text(
                title,
                textAlign: centerTitle ? TextAlign.center : TextAlign.start,
                style: titleStyle,
              ),
              if (subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle!,
                  textAlign: centerTitle ? TextAlign.center : TextAlign.start,
                  style: subtitleStyle,
                ),
              ],
            ],
          ),
        ),
      ],
    );

    return SectionContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (centerTitle)
            Stack(
              alignment: Alignment.center,
              children: [
                Center(child: headerContent),
                if (trailing != null)
                  Align(alignment: Alignment.centerRight, child: trailing!),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: headerContent,
                  ),
                ),
                ?trailing,
              ],
            ),

          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
