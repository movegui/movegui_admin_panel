import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/empty_panel.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/panel_item_widget.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';

class OrderStatusPanel extends StatelessWidget {
  final DashboardModelData stats;
  final List<ModuleItemViewModel>? items;

  const OrderStatusPanel({super.key, required this.stats, this.items});

  @override
  Widget build(BuildContext context) {
    final statusItems =
        items ??
        [
          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name: AppLocalizations.of(context)!.dashbord_orders_pending,

              id: '001',
              createdAt: DateTime.now(),
              description: '',
              isActive: true,
              type: ModuleType.laundry,
            ),
            value: '${stats.pendingOrders}',
            color: AppColors.warning,
            icon: Icons.circle_rounded,
          ),

          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name: AppLocalizations.of(context)!.dashbord_orders_preparing,
              id: '002',
              createdAt: DateTime.now(),
              description: '',
              isActive: true,
              type: ModuleType.laundry,
            ),
            value: '${stats.preparingOrders}',
            color: AppColors.info,
            icon: Icons.circle_rounded,
          ),

          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name: AppLocalizations.of(context)!.dashbord_orders_delivering,
              id: '003',
              createdAt: DateTime.now(),
              description: '',
              isActive: true,
              type: ModuleType.laundry,
            ),
            value: '${stats.deliveringOrders}',
            color: AppColors.on_delivery,
            icon: Icons.circle_rounded,
          ),

          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name: AppLocalizations.of(context)!.dashbord_orders_completed,
              id: '004',
              createdAt: DateTime.now(),
              description: '',
              isActive: true,
              type: ModuleType.laundry,
            ),
            value: '${stats.completedOrders}',
            color: AppColors.success,
            icon: Icons.circle_rounded,
          ),

          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name: AppLocalizations.of(context)!.dashbord_orders_cancelled,
              id: '005',
              createdAt: DateTime.now(),
              description: '',
              isActive: true,
              type: ModuleType.laundry,
            ),
            value: '${stats.cancelledOrders}',
            color: AppColors.error,
            icon: Icons.circle_rounded,
          ),
        ];

    if (statusItems.isEmpty) {
      return Card(
        child: EmptyPanel(
          icon: Icons.query_stats_rounded,
          title: 'Aucune commande',
          subtitle: 'Il n\'y a pas de commandes à afficher.',
        ),
      );
    }
    return DashBordCards(
      title: AppLocalizations.of(context)!.dashbord_orders_state_title,
      icon: Icons.query_stats_rounded,
      child: Column(
        children: statusItems
            .map(
              (status) => ListTile(title: PanelItemWidget(moduleItem: status)),
            )
            .toList(),
      ),
    );
  }
}
