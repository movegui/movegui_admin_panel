import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/error/message_widget.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_core/models/widget_info.dart';

class ButtonWidget extends StatelessWidget {
  final WidgetInfo buttonItem;
  final Widget? icon;
  final Future<void> Function(WidgetInfo item) onPressed;
  final TextStyle? textStyle;

  const ButtonWidget({
    super.key,
    required this.onPressed,
    required this.buttonItem,
    this.icon,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: icon ?? const SizedBox(),
      label: Text(
        buttonItem.title,
        style: Theme.of(context).textTheme.titleMedium ?? textStyle,
      ),
      onPressed: () async {
        if (buttonItem.enabled) {
          await onPressed(buttonItem);
        } else {
          MessageWidget.errorMessage(
            context,
            AppLocalizations.of(context)!.deactivate_button_title,
            AppLocalizations.of(context)!.deactivate_button_message,
            Icon(Icons.error, color: AppColors.error),
            FlushbarPosition.TOP,
          );
        }
      },
    );
  }
}
