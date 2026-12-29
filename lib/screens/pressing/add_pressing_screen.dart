import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_form_page.dart';
import 'package:movegui_core/consts/widget_constants.dart';

class AddPressingScreen extends StatelessWidget {
  const AddPressingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DashboardHeader(
          title: AppLocalizations.of(context)!.pressing_add_dashboard_title,
          subtitle: AppLocalizations.of(
            context,
          )!.pressing_add_dashboard_sub_title,
          onPressed: () async {
            context.go(RouteConstants.PRESSING_ALL_ROUTE);
          },
          buttonText: AppLocalizations.of(context)!.btn_all_cleaners,
        ),
        const SizedBox(height: WidgetConstants.sepWidget),
        Expanded(child: PressingFormPage()),
      ],
    );
  }
}
