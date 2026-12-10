import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/movegui_colors.dart';
import 'package:movegui_admin_panel/responsive_grid.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/util/menu_tile.dart';
import 'package:movegui_admin_panel/viewmodels/model_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_navigation_bar_widget.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/kpi_card.dart';
import 'package:movegui_admin_panel/widgets/app/menu/menu_item.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/business_analytics_picker_widget.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';
import 'package:uuid/uuid.dart';

enum ServiceType { restaurant, pressing, supermarket, pharmacy, delivery }

extension ServiceTypeColor on ServiceType {
  Color color(BuildContext context) {
    final colors = Theme.of(context).extension<MoveGuiColors>()!;

    switch (this) {
      case ServiceType.restaurant:
        return colors.restaurant;

      case ServiceType.pressing:
        return colors.pressing;

      case ServiceType.supermarket:
        return colors.supermarket;

      case ServiceType.pharmacy:
        return colors.pharmacy;

      case ServiceType.delivery:
        return colors.delivery;
    }
  }
}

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

Widget itemsWidget(
  DashboardModelData stats,
  DashboardService service,
  BuildContext context,
) {
  return ResponsiveGrid(
    children: [
      KpiCard(
        item: ModuleItemViewModel(
          title: '',
          enabled: true,
          routeName: '',
          model: ModuleItem(
            name: ModuleItemViewModel.order,
            description: '${stats.pendingOrders} en attente',
            id: Uuid().v4(),
            createdAt: DateTime.now(),
            isActive: true,
            type: ModuleType.kpi,
          ),
          icon: Icons.receipt_long_rounded,
          color: Colors.indigo,
          value: '${stats.totalOrders}',
        ),
      ),

      KpiCard(
        item: ModuleItemViewModel(
          title: '',
          enabled: true,
          routeName: '',
          model: ModuleItem(
            name: 'Clients',
            description: 'Utilisateurs clients',
            id: Uuid().v4(),
            createdAt: DateTime.now(),
            isActive: true,
            type: ModuleType.kpi,
          ),
          icon: Icons.people_alt_rounded,
          color: null,
          value: '${stats.totalCustomers}',
        ),
      ),
      KpiCard(
        item: ModuleItemViewModel(
          title: '',
          enabled: true,
          routeName: '',
          model: ModuleItem(
            name: 'Livreurs',
            description: '${stats.onlineDrivers} connectés',
            id: Uuid().v4(),
            createdAt: DateTime.now(),
            isActive: true,
            type: ModuleType.kpi,
          ),
          icon: Icons.delivery_dining_rounded,
          color: AppColors.violet,
          value: '${stats.totalDrivers}',
        ),
      ),

      KpiCard(
        item: ModuleItemViewModel(
          title: AppLocalizations.of(context)!.income_title,
          enabled: true,
          routeName: '',
          model: ModuleItem(
            name: ModuleItemViewModel.revenue,
            description: AppLocalizations.of(context)!.income_subtitle,
            id: Uuid().v4(),
            createdAt: DateTime.now(),
            isActive: true,
            type: ModuleType.laundry,
          ),
          icon: Icons.attach_money,
          color: Color(0xFF059669),
          value: service.formatGnf(stats.totalRevenue),
        ),
      ),
    ],
  );
}

/*

class MoveGuiOverviewPage extends StatelessWidget {
  const MoveGuiOverviewPage({
    super.key,
    required this.stats,
    required this.service,
    this.onShowCreateMenu,
  });
  final DashboardModelData stats;
  final DashboardService service;
  final VoidCallback? onShowCreateMenu;

  @override
  Widget build(BuildContext context) {
    return SectionContainerWidget(
      //   color: AppColors.background,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: _Dashboard(
              width: constraints.maxWidth,
              stats: stats,
              service: service,
              onShowCreateMenu: onShowCreateMenu,
            ),
          );
        },
      ),
    );
  }
}
*/
