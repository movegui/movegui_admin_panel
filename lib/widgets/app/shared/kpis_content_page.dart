import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/kpi_card.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';

class KpisContentPage extends StatelessWidget {
  final DashbordProgressionDataModel stats;

  const KpisContentPage({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = Responsive.isDesktop(context) ? 4 : 1;
        final orderProgress = _progressCalculation(
          stats.order.yesterdayCount,
          stats.order.todayCount,
        );
        final customerProgress = _progressCalculation(
          stats.customer.yesterdayCount,
          stats.customer.todayCount,
        );
        final establishmentProgress = _progressCalculation(
          stats.establishment.yesterdayCount,
          stats.establishment.todayCount,
        );
        final revenueProgress = _progressCalculationRevenue(
          stats.revenue.yesterdayRevenue,
          stats.revenue.todayRevenue,
        );

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          mainAxisExtent: 150,
          children: [
            KpiCard(
              item: ModuleItemViewModel(
                title: AppLocalizations.of(context)!.profile_menu_orders,
                enabled: true,
                routeName: '',
                subtitle: '$orderProgress% Vs Hier', //'+12% vs. hier',
                model: ModuleItem(
                  name: '${ModuleType.kpi}_${ModuleItemViewModel.order}',
                  description: 'toutes les commandes',
                  id: ModuleItemViewModel.order,
                  createdAt: DateTime.now(),
                  isActive: false,
                  type: ModuleType.kpi,
                ),
                icon: Icons.receipt_long,
                color: Color(0xFFA3171F),
                value: '${stats.totalOrders}',
              ),
            ),
            KpiCard(
              item: ModuleItemViewModel(
                title: AppLocalizations.of(context)!.dashboard_menu_customers,
                enabled: true,
                subtitle: '$customerProgress% Vs Hier', // '+8% vs. hier',,
                routeName: '',
                model: ModuleItem(
                  name: '${ModuleType.kpi}_${ModuleItemViewModel.customer}',
                  description: 'Tous les Clients',
                  id: ModuleItemViewModel.customer,
                  createdAt: DateTime.now(),
                  isActive: true,
                  type: ModuleType.kpi,
                ),
                icon: Icons.people_alt_rounded,
                color: Colors.lightBlue,
                value: '${stats.totalCustomers}',
              ),
            ),

            KpiCard(
              item: ModuleItemViewModel(
                title: AppLocalizations.of(
                  context,
                )!.dashboard_menu_establishments,
                enabled: true,
                subtitle:
                    '$establishmentProgress% ${AppLocalizations.of(context)!.static_module_item_pressing_actifs_title}', //'+2 actifs',,
                routeName: '',
                model: ModuleItem(
                  name:
                      '${ModuleType.kpi}_${ModuleItemViewModel.establishment}',
                  description: 'Tous les Etablissement',
                  id: ModuleItemViewModel.establishment,
                  createdAt: DateTime.now(),
                  isActive: true,
                  type: ModuleType.kpi,
                ),
                icon: Icons.store_rounded,
                color: Color(0xFF22A447),
                value: '${stats.totalEstablishments}',
              ),
            ),
            KpiCard(
              item: ModuleItemViewModel(
                title: AppLocalizations.of(context)!.income_title,
                enabled: true,
                subtitle: '$revenueProgress% Vs Hier',
                routeName: '',
                model: ModuleItem(
                  name: '${ModuleType.kpi}_${ModuleItemViewModel.revenue}',
                  description: 'Les Revenues', // '+15% vs. hier',
                  id: ModuleItemViewModel.revenue,
                  createdAt: DateTime.now(),
                  isActive: true,
                  type: ModuleType.kpi,
                ),
                icon: Icons.monetization_on_rounded,
                color: Color(0xFFF28C18),
                value: '${stats.totalRevenue}',
              ),
            ),
          ],
        );
      },
    );
  }

  double? _progressCalculation(int actualValue, int previousValue) {
    return previousValue == 0
        ? (actualValue == 0 ? 0.0 : null)
        : ((actualValue - previousValue) / previousValue) * 100;
  }

  double? _progressCalculationRevenue(num actualValue, num previousValue) {
    return previousValue == 0
        ? (actualValue == 0 ? 0.0 : null)
        : ((actualValue - previousValue) / previousValue) * 100;
  }
}
