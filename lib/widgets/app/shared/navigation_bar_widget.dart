import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_navigation_bar_widget.dart';
import 'package:movegui_admin_panel/viewmodels/menu_item_view_model.dart';

class NavigationBarWidget extends StatelessWidget {
  const NavigationBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardNavigationBarWidget(
      items: [
        MenuItemViewModel(
          title: AppLocalizations.of(context)!.dashboard_menu_overview,
          icon: Icons.dashboard_outlined,
          tooltipText: '',
          isActive: true,
          onTap: () {},
          routeName: RouteConstants.HOME_ROUTE,
          platformPermissions: {},
          establishmentPermissions: {},
        ),

        MenuItemViewModel(
          title: AppLocalizations.of(context)!.dashboard_menu_all_orders,
          icon: Icons.list_alt,
          tooltipText: '',
          isActive: false,
          onTap: () {},
          routeName: RouteConstants.ORDERS_ROUTE,
          platformPermissions: {},
          establishmentPermissions: {},
        ),

        MenuItemViewModel(
          title: AppLocalizations.of(context)!.income_title,
          icon: Icons.attach_money,
          tooltipText: '',
          isActive: false,
          onTap: () {},
          routeName: RouteConstants.ORDERS_ROUTE,
          platformPermissions: {},
          establishmentPermissions: {},
        ),

        MenuItemViewModel(
          title: AppLocalizations.of(context)!.dashboard_menu_customers,
          icon: Icons.people_alt_rounded,
          tooltipText: '',
          isActive: false,
          onTap: () {},
          routeName: RouteConstants.USERS_ROUTE,
          platformPermissions: {},
          establishmentPermissions: {},
        ),

        MenuItemViewModel(
          title: AppLocalizations.of(
            context,
          )!.dashboard_menu_all_establishments,
          icon: Icons.list,
          tooltipText: '',
          isActive: false,
          onTap: () {},
          routeName: RouteConstants.ESTABLISHMENTS_ROUTE,
          platformPermissions: {},
          establishmentPermissions: {},
        ),

        MenuItemViewModel(
          title: AppLocalizations.of(context)!.activities_title,
          icon: Icons.check_circle,
          tooltipText: '',
          isActive: false,
          onTap: () {},
          routeName: RouteConstants.Activities_ROUTE,
          platformPermissions: {},
          establishmentPermissions: {},
        ),
      ],
    );
  }
}
