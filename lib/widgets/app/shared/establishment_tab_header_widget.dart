import 'package:flutter/widgets.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/tab_header_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/table_header_widget.dart';
import 'package:movegui_core/l10n/core_localizations.dart';

class EstablishmentTabHeaderWidget extends StatelessWidget {
  const EstablishmentTabHeaderWidget({super.key});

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
    return TableHeaderWidget(
      headerNames: [
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.label_name,
          flex: 3,
          textAlign: TextAlign.left,
        ),
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.label_adress,
          flex: 3,
        ),
        TabHeaderViewModel(
          flex: 2,
          name: CoreLocalizations.of(context)!.label_phone,
        ),
        TabHeaderViewModel(
          flex: 2,
          name: AppLocalizations.of(context)!.label_locality,
        ),
        TabHeaderViewModel(
          flex: 2,
          name: AppLocalizations.of(context)!.tab_header_status_title,
        ),
        TabHeaderViewModel(flex: 2, name: 'Actions'),
      ],
    );
  }

  Widget buildMobile(BuildContext context) {
    return TableHeaderWidget(
      headerNames: [
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.label_name,
          flex: 2,
          textAlign: TextAlign.left,
        ),
        TabHeaderViewModel(name: CoreLocalizations.of(context)!.label_phone),
        TabHeaderViewModel(name: AppLocalizations.of(context)!.label_locality),
      ],
    );
  }
}
