import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/error/message_widget.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

class MenuTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final VoidCallback? onTap;
  final bool enabled;
  final String routeName;
  final Color? color;

  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    required this.enabled,
    required this.routeName,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = color ?? Theme.of(context).colorScheme.primary;

    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: IconTheme(
          data: IconThemeData(
            color: enabled ? primaryColor : AppColors.disabled,
          ),
          child: icon,
        ),

        hoverColor: AppColors.selectionColor,

        title: Text(
          title,
          style: TextStyle(
            fontSize: WidgetConstants.sepWidgetHeight * 2,
            fontWeight: FontWeight.w700,
            color: enabled ? primaryColor : AppColors.disabled,
          ),
        ),

        trailing: Icon(
          Icons.chevron_right,
          color: enabled ? primaryColor : AppColors.placeHolderText,
        ),

        onTap: enabled
            ? (onTap ?? () => context.go(routeName))
            : () => MessageWidget.errorMessage(
                context,
                AppLocalizations.of(context)!.deactivate_button_title,
                AppLocalizations.of(context)!.deactivate_button_message,
                Icon(Icons.error, color: AppColors.error),
                FlushbarPosition.TOP,
              ),
      ),
    );
  }

  /*

  @override
  Widget build(BuildContext context) {
    final primaryColor = color ?? Theme.of(context).colorScheme.primary;
    return Material(
      color: Colors.transparent,
      child: ListTile(
        leading: enabled
            ? IconTheme(
                data: IconThemeData(color: primaryColor),
                child: icon,
              )
            : IconTheme(
                data: IconThemeData(color: AppColors.disabled),
                child: icon,
              ),
        hoverColor: AppColors.selectionColor,
        title: Text(
          title,
          style: TextStyle(
            fontSize: WidgetConstants.sepWidgetHeight * 2,
            fontWeight: FontWeight.w700,
            color: enabled ? primaryColor : AppColors.disabled,
          ),
        ),
        trailing: enabled
            ? Icon(Icons.chevron_right, color: primaryColor)
            : Icon(Icons.chevron_right, color: AppColors.placeHolderText),
        onTap: enabled
            ? (onTap ?? () => context.go(routeName))
            : () => MessageWidget.errorMessage(
                context,
                AppLocalizations.of(context)!.deactivate_button_title,
                AppLocalizations.of(context)!.deactivate_button_message,
                Icon(Icons.error, color: AppColors.error),
                FlushbarPosition.TOP,
              ),
      ),
    );
  }
  */
}
