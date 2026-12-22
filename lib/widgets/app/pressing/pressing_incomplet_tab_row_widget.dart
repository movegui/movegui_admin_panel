import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/incomplete_module_configuration_model.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_configuration_status_badge.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget.dart';
import 'package:movegui_admin_panel/widgets/util/button_widget.dart';
import 'package:movegui_core/models/widget_info.dart';

class PressingIncompletTabRowWidget extends StatelessWidget {
  final IncompleteModuleConfigurationModel moduleItem;
  const PressingIncompletTabRowWidget({super.key, required this.moduleItem});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Responsive.isDesktop(context)
            ? buildDesktop(context)
            : buildMobile(context),
      ),
    );
  }

  Widget buildDesktop(BuildContext context) {
    return ListTile(
      title: Row(
        children: [
          Expanded(
            child: DisplayWidget(
              text: moduleItem.store.name,
              textAlign: TextAlign.left,
            ),
          ),
          Expanded(child: DisplayWidget(text: moduleItem.problem)),

          Expanded(
            child: Center(
              child: PressingConfigurationStatusBadge(
                isComplete:
                    moduleItem.store.isComplete == true &&
                    moduleItem.status == false,
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: 180,
                height: 48,
                child: ButtonWidget(
                  onPressed: (item) async {
                    context.push(
                      '${RouteConstants.PRESSING_EDIT_ROUTE}/${moduleItem.store.id}',
                    );
                  },
                  buttonItem: WidgetInfo(
                    title: AppLocalizations.of(context)!.btn_configure,
                    enabled: true,
                    routeName: '',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      onTap: () {
        context.push(
          '${RouteConstants.STORE_DETAIL_ROUTE}/${moduleItem.store.id}',
        );
      },
    );
  }

  Widget buildMobile(BuildContext context) {
    return ListTile(
      title: Row(
        children: [
          DisplayWidget(text: moduleItem.store.name, textAlign: TextAlign.left),
          DisplayWidget(text: moduleItem.problem),
          DisplayWidget(
            text: (moduleItem.store.isComplete == true)
                ? AppLocalizations.of(context)!.complete
                : AppLocalizations.of(context)!.incomplete,
          ),
        ],
      ),
      onTap: () {
        context.push(
          '${RouteConstants.STORE_DETAIL_ROUTE}/${moduleItem.store.id}',
        );
      },
    );
  }
}
