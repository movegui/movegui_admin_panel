import 'package:flutter/widgets.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget_title.dart';

class PressingTabHeaderWidget extends StatelessWidget {
  const PressingTabHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Responsive.isDesktop(context)
          ? buildDesktop(context)
          : buildMobile(context),
    );
  }

  Widget buildDesktop(BuildContext context) {
    return Row(
      children: [
        DisplayWidgetTitle(
          flex: 3,
          text: AppLocalizations.of(context)!.label_name,
          textAlign: TextAlign.left,
        ),

        DisplayWidgetTitle(
          flex: 3,
          text: AppLocalizations.of(context)!.label_adress,
        ),

        DisplayWidgetTitle(
          flex: 2,
          text: AppLocalizations.of(context)!.label_phone,
        ),

        DisplayWidgetTitle(
          flex: 2,
          text: AppLocalizations.of(context)!.label_municipality,
          //      textAlign: TextAlign.end,
        ),

        DisplayWidgetTitle(
          flex: 2,
          text: AppLocalizations.of(context)!.tab_header_status_title,
          //      textAlign: TextAlign.end,
        ),

        DisplayWidgetTitle(flex: 2, text: 'Actions', textAlign: TextAlign.end),
      ],
    );
  }

  Widget buildMobile(BuildContext context) {
    return Row(
      children: [
        DisplayWidgetTitle(
          flex: 3,
          text: AppLocalizations.of(context)!.label_name,
          textAlign: TextAlign.left,
        ),

        DisplayWidgetTitle(
          flex: 2,
          text: AppLocalizations.of(context)!.label_phone,
        ),

        DisplayWidgetTitle(
          flex: 2,
          text: AppLocalizations.of(context)!.label_municipality,
        ),
      ],
    );
  }
}
