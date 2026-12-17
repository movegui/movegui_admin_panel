import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/order_evolution_label_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/establishment_services_panel.dart';
import 'package:movegui_admin_panel/widgets/app/shared/order_evolution_panel.dart';
import 'package:movegui_admin_panel/widgets/app/shared/order_status_panel.dart';
import 'package:movegui_core/models/model.dart';
import 'package:uuid/uuid.dart';

class BusinessAnalyticsContentPage extends StatelessWidget {
  const BusinessAnalyticsContentPage({super.key, required this.stats});
  final DashbordProgressionDataModel stats;

  @override
  Widget build(BuildContext context) {
    final List<OrderEvolutionLabelViewModel> labels = [
      OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.oneDay,
        enabled: true,
        routeName: '',
        model: Model(
          id: Uuid().v4(),
          name: 'oneDay',
          createdAt: DateTime.now(),
        ),
        period: OrderEvolutionPeriod.oneDay,
      ),
      OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.oneWeek,
        enabled: true,
        routeName: '',
        model: Model(
          id: Uuid().v4(),
          name: 'oneWeek',
          createdAt: DateTime.now(),
        ),
        period: OrderEvolutionPeriod.oneWeek,
      ),
      OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.oneMonth,
        enabled: true,
        routeName: '',
        model: Model(
          id: Uuid().v4(),
          name: 'oneMonth',
          createdAt: DateTime.now(),
        ),
        period: OrderEvolutionPeriod.oneMonth,
      ),
      OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.sixMonths,
        enabled: true,
        routeName: '',
        model: Model(
          id: Uuid().v4(),
          name: 'sixMonths',
          createdAt: DateTime.now(),
        ),
        period: OrderEvolutionPeriod.sixMonths,
      ),
      OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.oneYear,
        enabled: true,
        routeName: '',
        model: Model(
          id: Uuid().v4(),
          name: 'oneYear',
          createdAt: DateTime.now(),
        ),
        period: OrderEvolutionPeriod.oneYear,
      ),
      OrderEvolutionLabelViewModel(
        title: AppLocalizations.of(context)!.max,
        enabled: true,
        routeName: '',
        model: Model(id: Uuid().v4(), name: 'max', createdAt: DateTime.now()),
        period: OrderEvolutionPeriod.max,
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = Responsive.isDesktop(context);

        if (!horizontal) {
          return Column(
            children: [
              OrderEvolutionPanel(labels: labels),
              SizedBox(height: WidgetConstants.sepWidget),
              OrderStatusPanel(stats: stats),
              SizedBox(height: WidgetConstants.sepWidget),
              EstablishmentServicesPanel(stats: stats),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: SizedBox(
                height: 340,
                child: OrderEvolutionPanel(labels: labels),
              ),
            ),
            SizedBox(width: WidgetConstants.sepWidget),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 340,
                child: OrderStatusPanel(stats: stats),
              ),
            ),
            SizedBox(width: WidgetConstants.sepWidget),
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 340,
                child: EstablishmentServicesPanel(stats: stats),
              ),
            ),
          ],
        );
      },
    );
  }
}
