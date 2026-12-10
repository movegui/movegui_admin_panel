import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';

class SectionContainerWidget extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double? width;
  final double? height;
  final double? padding;

  const SectionContainerWidget({
    super.key,
    required this.child,
    this.color,
    this.height,
    this.width,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: EdgeInsets.all(padding ?? WidgetConstants.sepWidget),
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E7EF), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
