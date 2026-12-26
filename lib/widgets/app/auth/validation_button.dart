import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/util/button_widget.dart';
import 'package:movegui_core/models/widget_info.dart';

class ValidationButton extends StatelessWidget {
  final Future<void> Function(WidgetInfo item) fn;
  final WidgetInfo buttonItem;
  final Widget? icon;

  const ValidationButton({
    super.key,
    required this.fn,
    required this.buttonItem,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Row(
      children: [
        Flexible(
          child: Center(
            child: SizedBox(
              width: Responsive.isMobile(context) ? size.width * 0.5 : 300,
              child: ButtonWidget(
                onPressed: fn,
                buttonItem: buttonItem,
                icon: icon,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
