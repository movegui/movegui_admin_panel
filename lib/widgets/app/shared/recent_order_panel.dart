import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/methods/show_error_alert.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_order_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/tab_header_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/empty_panel.dart';
import 'package:movegui_admin_panel/widgets/app/shared/table_header_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/table_dashboard_row_widget.dart';

class RecentOrderPanel extends StatefulWidget {
  const RecentOrderPanel({super.key});

  @override
  State<RecentOrderPanel> createState() => _RecentOrderPanelState();
}

class _RecentOrderPanelState extends State<RecentOrderPanel> {
  late Stream<List<EstablishmentOrderViewModel>> _ordersStream;
  late DashboardService<EstablishmentOrderViewModel> service;

  @override
  void initState() {
    super.initState();
    service = getIt<DashboardService<EstablishmentOrderViewModel>>();
    _initializeStream();
  }

  @override
  void didUpdateWidget(covariant RecentOrderPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  void _initializeStream() {
    _ordersStream = service.getLatestOrders(
      fromJson: EstablishmentOrderViewModel.fromJson,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DashBordCards(
      title: AppLocalizations.of(context)!.last_orders,
      icon: Icons.receipt_long,
      trailing: TextButton(
        onPressed: () {
          // Navigation vers toutes les commandes
        },
        child: Text(AppLocalizations.of(context)!.see_all),
      ),
      child: StreamBuilder<List<EstablishmentOrderViewModel>>(
        stream: _ordersStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            showErrorAlertBar(
              context,
              AppLocalizations.of(context)!.error_loading_orders,
            );
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return Center(
              child: EmptyPanel(
                icon: Icons.receipt_long_outlined,
                title: AppLocalizations.of(context)!.last_empty_orders_title,
                subtitle: AppLocalizations.of(
                  context,
                )!.last_empty_orders_subtitle,
              ),
            );
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TableHeaderWidget(
                headerNames: [
                  TabHeaderViewModel(name: 'Date'),
                  TabHeaderViewModel(
                    name: AppLocalizations.of(context)!.order_id,
                  ),
                  TabHeaderViewModel(
                    name: AppLocalizations.of(context)!.customer,
                  ),
                  TabHeaderViewModel(
                    name: AppLocalizations.of(context)!.establishment,
                  ),
                  TabHeaderViewModel(
                    name: AppLocalizations.of(context)!.amount,
                  ),
                  TabHeaderViewModel(
                    name: AppLocalizations.of(context)!.tab_header_status_title,
                  ),
                ],
              ),

              Divider(
                height: 1,
                thickness: 1,
                color: Theme.of(context).primaryColor,
              ),

              ...orders.map((order) => TableDashboardRowWidget(order: order)),
            ],
          );
        },
      ),
    );
  }
}
