import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/panel_item_widget.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';

class ServicesPanel extends StatelessWidget {
  final DashboardModelData stats;
  final List<ModuleItemViewModel>? items;

  const ServicesPanel({super.key, required this.stats, this.items});

  @override
  Widget build(BuildContext context) {
    final servvices =
        items ??
        [
          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name:
                  AppLocalizations.of(
                    context,
                  )?.static_module_item_pressing_title ??
                  'Pressing',
              id: '001',
              createdAt: DateTime.now(),
              description:
                  AppLocalizations.of(
                    context,
                  )?.static_module_item_pressing_subtitle ??
                  'Pressing',
              isActive: true,
              type: ModuleType.kpi,
            ),
            value: '${stats.pressings}',
            color: Colors.indigo,
            icon: Icons.local_laundry_service,
            onTap: () {
              context.push(RouteConstants.PRESSING_ALL_ROUTE);
            },
          ),

          ModuleItemViewModel(
            color: AppColors.placeHolderText,
            icon: Icons.restaurant,
            title:
                AppLocalizations.of(context)?.module_restaurant_name ??
                'Restaurants',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name:
                  AppLocalizations.of(context)?.module_restaurant_name ??
                  'Restaurants',
              id: '002',
              createdAt: DateTime.now(),
              description: '',
              isActive: false,
              type: ModuleType.kpi,
            ),
            value: '${stats.restaurants}',
            onTap: () {
              context.push(RouteConstants.RESTAURANT_ALL_ROUTE);
            },
          ),

          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name:
                  AppLocalizations.of(context)?.module_super_market_name ??
                  'Supermarchés',

              id: '003',
              createdAt: DateTime.now(),
              description: '',
              isActive: false,
              type: ModuleType.kpi,
            ),
            value: '${stats.supermarkets}',
            color: AppColors.placeHolderText,
            icon: Icons.storefront,
          ),

          ModuleItemViewModel(
            title: '',
            enabled: true,
            routeName: '',
            model: ModuleItem(
              name:
                  AppLocalizations.of(context)?.module_pharmacy_name ??
                  'Pharmacies',
              id: '004',
              createdAt: DateTime.now(),
              description: '',
              isActive: false,
              type: ModuleType.kpi,
            ),
            value: '${stats.pharmacies}',
            color: AppColors.placeHolderText,
            icon: Icons.local_pharmacy,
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
                child: PanelItemWidget(moduleItem: service),
              ),
            )
            .toList(),
      ),
    );
  }
}
