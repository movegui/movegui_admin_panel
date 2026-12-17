import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/util/menu_tile.dart';
import 'package:movegui_admin_panel/viewmodels/model_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_navigation_bar_widget.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/menu/menu_item.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/business_analytics_picker_widget.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.stats, required this.service});
  final DashbordProgressionDataModel stats;
  final DashboardService service;

  void _showCreateMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MenuTile(
                  title: AppLocalizations.of(context)!.btn_add_pressing,
                  icon: Icon(Icons.dry_cleaning),
                  enabled: true,
                  routeName: RouteConstants.PRESSING_ADD_ROUTE,
                ),

                MenuTile(
                  title: AppLocalizations.of(context)!.restaurant_add_bar_title,
                  icon: Icon(Icons.restaurant),
                  enabled: false,
                  routeName: RouteConstants.RESTAURANT_ROUTE,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {},
      child: Column(
        children: [
          DashboardHeader(
            title: AppLocalizations.of(context)!.dashbord_movegui_title,
            subtitle: AppLocalizations.of(context)!.dashbord_movegui_sub_title,
            onPressed: () async {
              _showCreateMenu(context);
            },
            actions: [
              SizedBox(
                width: 200,
                height: WidgetConstants.dahboardButtonHeight,
                child: BusinessAnalyticsPickerWidget(
                  onPeriodChanged: (ModelViewModel? value) {
                    //    print('value change');
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: WidgetConstants.sepWidget * 0.5),
          _buildNavigationBar(context),

          const SizedBox(height: WidgetConstants.sepWidget * 0.5),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(
                    WidgetConstants.sepWidget * 0.5,
                  ),
                  child: DashboardContentPage(
                    width: constraints.maxWidth,
                    stats: stats,
                    onShowCreateMenu: () => _showCreateMenu(context),
                    service: service,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildNavigationBar(BuildContext context) {
  return DashboardNavigationBarWidget(
    items: [
      MenuItem(
        title: AppLocalizations.of(context)!.dashboard_menu_overview,
        icon: Icons.dashboard_outlined,
        route: RouteConstants.HOME_ROUTE,
        enabled: true,
      ),

      MenuItem(
        title: AppLocalizations.of(context)!.dashboard_menu_all_orders,
        icon: Icons.list_alt,
        route: RouteConstants.ORDERS_ROUTE,
        enabled: false,
      ),

      MenuItem(
        title: AppLocalizations.of(context)!.income_title,
        icon: Icons.attach_money,
        route: RouteConstants.ORDERS_ROUTE,
        enabled: false,
      ),

      MenuItem(
        title: AppLocalizations.of(context)!.dashboard_menu_customers,
        icon: Icons.people_alt_rounded,
        route: RouteConstants.USERS_ROUTE,
        enabled: false,
      ),

      MenuItem(
        title: AppLocalizations.of(context)!.dashboard_menu_all_establishments,
        icon: Icons.list,
        route: RouteConstants.ESTABLISHMENTS_ROUTE,
        enabled: false,
      ),

      MenuItem(
        title: AppLocalizations.of(context)!.activities_title,
        icon: Icons.check_circle,
        route: RouteConstants.Activities_ROUTE,
        enabled: false,
      ),
    ],
  );
}
