import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_service_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/panel_item_widget.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/extension/config_type_ui_extension.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';

class EstablishmentServicesPanel extends StatelessWidget {
  final DashboardModelData stats;
  final List<EstablishmentServiceViewModel>? items;

  const EstablishmentServicesPanel({
    super.key,
    required this.stats,
    this.items,
  });

  @override
  Widget build(BuildContext context) {
    final servvices =
        items ??
        [
          EstablishmentServiceViewModel(
            title:
                AppLocalizations.of(
                  context,
                )?.static_module_item_pressing_title ??
                'Pressing',
            value: '${stats.pressings}',
            establishment: EstablishmentType.laundry,
            routeName: RouteConstants.PRESSING_ROUTE,
          ),

          EstablishmentServiceViewModel(
            title:
                AppLocalizations.of(context)?.module_restaurant_name ??
                'Restaurants',
            value: '${stats.restaurants}',
            establishment: EstablishmentType.restaurant,
            routeName: RouteConstants.RESTAURANT_ROUTE,
          ),

          EstablishmentServiceViewModel(
            title:
                AppLocalizations.of(context)?.module_super_market_name ??
                'Supermarchés',
            value: '${stats.supermarkets}',
            establishment: EstablishmentType.superMarket,
            routeName: RouteConstants.SUPER_MARKET_ROUTE,
          ),
          EstablishmentServiceViewModel(
            title:
                AppLocalizations.of(context)?.module_pharmacy_name ??
                'Pharmacies',
            value: '${stats.pharmacies}',
            establishment: EstablishmentType.pharmacy,
            routeName: RouteConstants.PHARMACY_ROUTE,
          ),
        ];
    return DashBordCards(
      title:
          AppLocalizations.of(context)?.dashboard_services_title ??
          'Our Services',
      icon: Icons.dashboard_customize_rounded,
      trailing: TextButton(
        onPressed: () {},
        child: const Text('Voir tout les services'),
      ),
      child: Column(
        children: servvices
            .map(
              (service) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: PanelItemWidget(
                  viewModel: service.viewModel,
                  color: service.establishment.module.color,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
