import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/tab_header_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/table_header_widget.dart';

class PressingIncompleteTabHeader extends StatelessWidget {
  const PressingIncompleteTabHeader({super.key});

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
          name: AppLocalizations.of(context)!.tab_header_name,
          textAlign: TextAlign.left,
        ),
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.tab_header_problem,
        ),
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.tab_header_status_title,
        ),
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.tab_header_actions,
        ),
      ],
    );
  }

  Widget buildMobile(BuildContext context) {
    return TableHeaderWidget(
      headerNames: [
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.tab_header_name,
          textAlign: TextAlign.left,
        ),
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.tab_header_problem,
        ),
        TabHeaderViewModel(
          name: AppLocalizations.of(context)!.tab_header_status_title,
          textAlign: TextAlign.end,
        ),
      ],
    );
  }
}
