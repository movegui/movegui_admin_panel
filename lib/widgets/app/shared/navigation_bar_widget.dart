import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_navigation_bar_widget.dart';
import 'package:movegui_admin_panel/widgets/app/menu/menu_item.dart';

class NavigationBarWidget extends StatelessWidget {
  const NavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
          title: AppLocalizations.of(
            context,
          )!.dashboard_menu_all_establishments,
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
}
