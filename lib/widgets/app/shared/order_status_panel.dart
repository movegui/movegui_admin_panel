import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/order_status_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/empty_panel.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/panel_item_widget.dart';
import 'package:movegui_core/enum/enum_order_status.dart';
import 'package:movegui_core/extension/order_status_ui_extension.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';

class OrderStatusPanel extends StatelessWidget {
  final DashboardModelData stats;
  final List<OrderStatusViewModel>? items;

  const OrderStatusPanel({super.key, required this.stats, this.items});

  @override
  Widget build(BuildContext context) {
    final statusItems =
        items ??
        [
          OrderStatusViewModel(
            status: OrderStatus.pending,
            title: AppLocalizations.of(context)!.dashbord_orders_pending,
            value: '${stats.pendingOrders}',
          ),

          OrderStatusViewModel(
            status: OrderStatus.processing,
            title: AppLocalizations.of(context)!.dashbord_orders_preparing,
            value: '${stats.preparingOrders}',
          ),
          OrderStatusViewModel(
            status: OrderStatus.delivered,
            title: AppLocalizations.of(context)!.dashbord_orders_delivering,
            value: '${stats.deliveringOrders}',
          ),
          OrderStatusViewModel(
            status: OrderStatus.completed,
            title: AppLocalizations.of(context)!.dashbord_orders_completed,
            value: '${stats.completedOrders}',
          ),
          OrderStatusViewModel(
            status: OrderStatus.cancelled,
            title: AppLocalizations.of(context)!.dashbord_orders_cancelled,
            value: '${stats.cancelledOrders}',
          ),
        ];

    if (statusItems.isEmpty) {
      return Card(
        child: EmptyPanel(
          icon: Icons.query_stats_rounded,
          title: AppLocalizations.of(context)!.no_order_title,
          subtitle: AppLocalizations.of(context)!.no_order_subtitle,
        ),
      );
    }
    return DashBordCards(
      title: AppLocalizations.of(context)!.dashbord_orders_state_title,
      icon: Icons.query_stats_rounded,
      child: Column(
        children: statusItems
            .map(
              (orderStatus) => ListTile(
                title: PanelItemWidget(
                  viewModel: orderStatus.viewModel,
                  color: orderStatus.status.color,
                ),
                onTap: orderStatus.viewModel.onTap,
              ),
            )
            .toList(),
      ),
    );
  }
}
