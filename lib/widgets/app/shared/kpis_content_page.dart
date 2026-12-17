import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/kpi_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/kpi_card.dart';
import 'package:movegui_core/enum/enum_kpi_type.dart';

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
              item: KpiViewModel(
                title: AppLocalizations.of(context)!.profile_menu_orders,
                value: '${stats.totalOrders}',
                kpi: KpiType.order,
                subtitle: '$orderProgress% Vs Hier',
              ),
              progress: orderProgress,
            ),
            KpiCard(
              item: KpiViewModel(
                title: AppLocalizations.of(context)!.dashboard_menu_customers,
                value: '${stats.totalCustomers}',
                kpi: KpiType.customer,
                subtitle: '$customerProgress% Vs Hier',
              ),
              progress: customerProgress,
            ),
            KpiCard(
              item: KpiViewModel(
                title: AppLocalizations.of(
                  context,
                )!.dashboard_menu_establishments,
                value: '${stats.totalEstablishments}',
                kpi: KpiType.establishment,
                subtitle:
                    '$establishmentProgress% ${AppLocalizations.of(context)!.static_module_item_pressing_actifs_title}',
              ),
              progress: establishmentProgress,
            ),
            KpiCard(
              item: KpiViewModel(
                title: AppLocalizations.of(context)!.income_title,
                value: '${stats.totalRevenue}',
                kpi: KpiType.revenue,
                subtitle: '$revenueProgress% Vs Hier',
              ),
              progress: revenueProgress,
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
