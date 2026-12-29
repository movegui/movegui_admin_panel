import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_core/consts/app_colors.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/error/message_widget.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/widget/button/button_widget.dart';

class AuthLinkWidget extends StatefulWidget {
  final String? email;

  const AuthLinkWidget({super.key, this.email});
  @override
  State<StatefulWidget> createState() => AuthLinkWidgetState();
}

class AuthLinkWidgetState extends State<AuthLinkWidget> {
  void _onPressed(BuildContext context, WidgetInfo item) {
    if (!item.enabled) {
      MessageWidget.errorMessage(
        context,
        CoreLocalizations.of(context)!.deactivate_button_title,
        CoreLocalizations.of(context)!.deactivate_button_message,
        Icon(Icons.error, color: AppColors.error),
        FlushbarPosition.TOP,
      );
    } else {
      context.go(item.routeName!, extra: {widget.email});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: ButtonWidget(
              onPressed: (buttomItem) async {
                _onPressed(context, buttomItem);
              },
              buttonItem: WidgetInfo(
                title: AppLocalizations.of(
                  context,
                )!.label_login_forget_password,
                enabled: true,
                routeName: RouteConstants.FORGET_PASSWORD_ROUTE,
              ),
              icon: Icon(Ionicons.keyOutline),
            ),
          ),
        ),
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(
              left: WidgetConstants.sepWidgetHeight,
              right: WidgetConstants.sepWidgetHeight,
            ),
            child: ButtonWidget(
              onPressed: (buttomItem) async {
                _onPressed(context, buttomItem);
                null;
              },
              buttonItem: WidgetInfo(
                title: AppLocalizations.of(context)!.label_registration,
                enabled: false,
                routeName: RouteConstants.REGISTER_ROUTE,
              ),
              icon: Icon(Ionicons.person),
            ),
          ),
        ),
      ],
    );
  }
}
