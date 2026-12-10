import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/models/establishment/establishment_details_model.dart';
import 'package:movegui_admin_panel/models/pressing/pressing_dashboard_model_data.dart';
import 'package:movegui_admin_panel/models/pressing/pressing_details_model_data.dart';
import 'package:movegui_admin_panel/screens/dashboard_screen.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/pressing_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/store/store_details_page.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

import 'package:movegui_core/models/user/user_model.dart';
import 'package:uuid/uuid.dart';

class PressingDetailsScreen extends DashboardScreen {
  final String storeId;
  PressingDetailsScreen({super.key, required this.storeId})
    : super(
        pageBuilder: (stats, service) => _PressingDashboardLoader(
          stats: stats,
          service: service,
          storeId: storeId,
        ),
      );
}

class _PressingDashboardLoader extends StatefulWidget {
  const _PressingDashboardLoader({
    required this.stats,
    required this.service,
    required this.storeId,
  });

  final DashbordProgressionDataModel stats;
  final DashboardService service;
  final String storeId;

  @override
  State<_PressingDashboardLoader> createState() =>
      _PressingDashboardLoaderState();
}

class _PressingDashboardLoaderState extends State<_PressingDashboardLoader> {
  late final Future<EstablishmentDetailsModel> _dashboardData;

  @override
  void initState() {
    super.initState();
    _dashboardData = _loadDashboardData(widget.storeId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<EstablishmentDetailsModel>(
      future: _dashboardData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text(snapshot.error.toString()));
        }

        final data = snapshot.data!;

        return StoreDetailsPage(
          staticsItems: data.staticsItems,
          model: data.model,
          stats: widget.stats,
          service: widget.service,
          staff: data.staff,
        );
      },
    );
  }

  Future<EstablishmentDetailsModel> _loadDashboardData(String id) async {
    final pressingService = getIt<PressingService>();
    final pressing = await pressingService.getModelById(id);
    final services = await pressingService.getAllServices(pressing.id);
    final staff = await pressingService.getStaff(pressing);
    final dashboardData = await getDashboardData(pressing, services, staff);
    final staticsItems = await getStaticItems(dashboardData);

    return EstablishmentDetailsModel(
      model: pressing,
      staticsItems: staticsItems,
      staff: staff ?? [],
    );
  }

  Future<PressingDetailsModelData> getDashboardData(
    LaundryModel pressing,
    List<LaundryCatalogItemModel> services,
    List<UserModel>? staff,
  ) async {
    final totalEmployes = (staff ?? [])
        .where((elem) => elem.role == UserRole.Employe)
        .length;
    final totalsManagers = (staff ?? [])
        .where((elem) => elem.role == UserRole.Manager)
        .length;
    final totalsOwners = (staff ?? [])
        .where((elem) => elem.role == UserRole.Owner)
        .length;
    final totalServices = services.length;
    final totalActifsServices = services
        .where((service) => service.isActive == true)
        .length;
    final totalserviceTypes = services
        .map((service) => service.serviceType.id)
        .toSet()
        .length;
    final configuredOpeningHours = pressing.weeklyHours
        .where((hour) => hour.isOpen && hour.slots.isNotEmpty)
        .length;

    return PressingDetailsModelData(
      totalEmployes: totalEmployes,
      totalsManagers: totalsManagers,
      totalsOwners: totalsOwners,
      totalServices: totalServices,
      totalserviceTypes: totalserviceTypes,
      configuredOpeningHours: configuredOpeningHours,
      totalActifsServices: totalActifsServices,
      totalInactifsServices: totalServices - totalActifsServices,
      totalOrders: 0,
      pendingOrders: 0,
      preparingOrders: 0,
      deliveringOrders: 0,
      completedOrders: 0,
      cancelledOrders: 0,
      totalCustomers: 0,
      totalDrivers: 0,
      onlineDrivers: 0,
      restaurants: 0,
      pressings: 0,
      supermarkets: 0,
      pharmacies: 0,
      totalRevenue: 0,
    );
  }

  Future<List<ModuleItemViewModel>> getConfiguredModules(
    PressingDashboardModelData data,
  ) async {
    return [
      ModuleItemViewModel(
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_title,
          description: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: data.totalPressings > 0,
          type: ModuleType.pastry,
        ),
        icon: Icons.dry_cleaning,
        color: const Color(0xFFD81B60),
        value: '${data.totalPressings}',
        title: '',
        enabled: true,
        routeName: '',
        /*
        valueLabel: AppLocalizations.of(
          context,
        )!.module_configuration_item_pressing_title,
        buttonLabel: AppLocalizations.of(context)!.btn_manage,
        onPressed: () => context.go(RouteConstants.PRESSING_ALL_ROUTE),
        */
      ),

      ModuleItemViewModel(
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_type_service_title,
          description: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_type_service_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: data.serviceTypes > 0,
          type: ModuleType.laundry,
        ),
        icon: Icons.layers_rounded,
        color: const Color(0xFF1976D2),
        value: '${data.serviceTypes}',
        title: '',
        enabled: true,
        routeName: '',

        /*
        valueLabel: AppLocalizations.of(
          context,
        )!.module_configuration_item_pressing_type_service_title,
        buttonLabel: AppLocalizations.of(context)!.btn_see,
        onPressed: () => context.go(RouteConstants.PRESSING_TYPE_SERVICE_ROUTE),
        */
      ),

      ModuleItemViewModel(
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_open_hours_title,
          description: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_open_hours_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: data.configuredOpeningHours > 0 && data.totalPressings > 0,
          type: ModuleType.laundry,
        ),
        icon: Icons.schedule_rounded,
        color: const Color(0xFF16A34A),
        value: '${data.configuredOpeningHours} / ${data.totalPressings}',
        title: '',
        enabled: true,
        routeName: '',

        /*
        valueLabel: AppLocalizations.of(context)!.pressing_service_configured,
        buttonLabel: AppLocalizations.of(context)!.btn_see,
        onPressed: () => context.go(RouteConstants.PRESSING_ALL_ROUTE),
        */
      ),

      ModuleItemViewModel(
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_configured_services_title,
          description: AppLocalizations.of(
            context,
          )!.module_configuration_item_pressing_configured_services_subtitle,
          /*
          icon: Icons.local_laundry_service_rounded,
          color: const Color(0xFFF59E0B),
          value: '${data.configuredServices}',
          */
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: data.configuredServices > 0,
          type: ModuleType.laundry,
        ),
        icon: Icons.local_laundry_service_rounded,
        color: const Color(0xFFF59E0B),
        value: '${data.configuredServices}',
        title: '',
        enabled: true,
        routeName: '',

        /*
        valueLabel: AppLocalizations.of(context)!.store_services_title,
        buttonLabel: AppLocalizations.of(context)!.btn_see,
        onPressed: () => context.go(RouteConstants.PRESSING_ALL_ROUTE),
        */
      ),
    ];
  }

  Future<List<ModuleItemViewModel>> getStaticItems(
    PressingDetailsModelData data,
  ) async {
    return [
      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_owners_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_owners_title,
          //  value: '${data.totalsOwners}',
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_owners_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.apartment_rounded,
        color: const Color(0xFF7047E3),
        value: '${data.totalsOwners}',
      ),

      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_managers_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_managers_title,
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_managers_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.apartment_rounded,
        color: const Color(0xFF7047E3),
        value: '${data.totalsManagers}',
      ),

      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_employes_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_employes_title,
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_employes_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.apartment_rounded,
        color: const Color(0xFF7047E3),
        value: '${data.totalEmployes}',
      ),

      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_total_services_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_total_services_title,
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_total_services_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.layers_rounded,
        color: const Color(0xFF1976D2),
        value: '${data.totalServices}',
      ),

      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_actifs_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_actifs_title,
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_services_actifs_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.check_circle_rounded,
        color: const Color(0xFF16A34A),
        value: '${data.totalActifsServices}',
      ),

      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_inactifs_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_inactifs_title,
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_services_inactifs_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.cancel_rounded,
        color: const Color(0xFFDC2626),
        value: '${data.totalInactifsServices}',
      ),

      ModuleItemViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_configured_services_title,
        enabled: true,
        routeName: '',
        model: ModuleItem(
          name: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_configured_services_title,
          description: AppLocalizations.of(
            context,
          )!.static_module_item_pressing_configured_services_subtitle,
          id: Uuid().v4(),
          createdAt: DateTime.now(),
          isActive: true,
          type: ModuleType.kpi,
        ),
        icon: Icons.layers_rounded,
        color: const Color(0xFF1976D2),
        value: '${data.totalServices}',
      ),
    ];
  }
}
