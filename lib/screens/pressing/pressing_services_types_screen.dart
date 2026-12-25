import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/extension/user_role_permissions.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/models/services_types_dashboard_model.dart';
import 'package:movegui_admin_panel/models/services_types_dashboard_model_data.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/screens/dashboard_screen.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_services_type_form_service.dart';
import 'package:movegui_admin_panel/services/pressing_services_types_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/util/pressing_service_type_form_controller.dart';
import 'package:movegui_admin_panel/viewmodels/config_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/kpi_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/dashboard/model_types_dahsboard_page.dart';
import 'package:movegui_admin_panel/widgets/app/widget_403.dart';
import 'package:movegui_core/enum/enum_config_type.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/enum/enum_kpi_type.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';

class PressingServicesTypesScreen extends DashboardScreen {
  PressingServicesTypesScreen({super.key})
    : super(
        pageBuilder: (stats, service) => _PressingServicesTypesDashboardLoader(
          stats: stats,
          service: service,
        ),
      );
}

class _PressingServicesTypesDashboardLoader extends ConsumerStatefulWidget {
  const _PressingServicesTypesDashboardLoader({
    required this.stats,
    required this.service,
  });

  final DashbordProgressionDataModel stats;
  final DashboardService service;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PressingServicesTypesDashboardLoaderState();
}

class _PressingServicesTypesDashboardLoaderState
    extends ConsumerState<_PressingServicesTypesDashboardLoader> {
  late final Future<ServicesTypesDashboardModel> _dashboardData;
  bool _hasStartedDashboardLoad = false;
  late AppLocalizations _localizations;
  late LaundryServiceTypeModel selectedType;
  String searchText = '';
  late PressingServicesTypesService pressingServicesTypesService;
  late PressingServicesTypeFormService pressingServicesTypeFormService;

  @override
  void initState() {
    super.initState();
    pressingServicesTypesService = getIt<PressingServicesTypesService>();
    pressingServicesTypeFormService = getIt<PressingServicesTypeFormService>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _localizations = AppLocalizations.of(context)!;
    if (!_hasStartedDashboardLoad) {
      _hasStartedDashboardLoad = true;
      _dashboardData = _loadDashboardData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(userProviderState).user;

    final canManageGlobalTypes =
        currentUser?.role.hasPermission({
          PlatformPermission.manageGlobalServiceTypes,
        }) ??
        false;

    return canManageGlobalTypes
        ? FutureBuilder<ServicesTypesDashboardModel>(
            future: _dashboardData,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }

              final data = snapshot.data!;
              final normalizedSearch = searchText.trim().toLowerCase();
              final visibleModules = (data.modules ?? [])
                  .whereType<ModuleConfigurationItemViewModel>()
                  .where((module) {
                    final matchesType =
                        selectedType.id == '0999' ||
                        module.item.viewModel.model.id == selectedType.id;
                    final matchesSearch =
                        normalizedSearch.isEmpty ||
                        module.item.viewModel.title.toLowerCase().contains(
                          normalizedSearch,
                        ) ||
                        module.item.viewModel.subtitle!.toLowerCase().contains(
                          normalizedSearch,
                        );
                    return matchesType && matchesSearch;
                  })
                  .toList();

              return ModelTypesDahsboardPage<
                LaundryServiceTypeModel,
                PressingServicesTypesService,
                PressingServiceTypeFormController,
                PressingServicesTypeFormService
              >(
                stats: widget.stats,
                service: widget.service,
                staticsItems: data.staticsItems ?? [],
                modules: visibleModules,
                types: data.types,
                selectedType: selectedType,
                onTypeChange: (LaundryServiceTypeModel? value) {
                  if (value == null) return;
                  setState(() {
                    selectedType = value;
                  });
                },
                onSearchChanged: (String value) {
                  setState(() {
                    searchText = value;
                  });
                },
                onEdit: (ModuleConfigurationItemViewModel value) {},
                onDelete: (ModuleConfigurationItemViewModel value) {},
                onChangeStatus: (ModuleConfigurationItemViewModel module) {
                  setState(() {
                    module.item.viewModel.model.isActive =
                        !(module.item.viewModel.model.isActive ?? false);
                  });
                },
                onRegister:
                    (
                      List<PressingServiceTypeFormController> controllers,
                    ) async {
                      final addedTypes = await pressingServicesTypeFormService
                          .getModels(controllers);
                      if (addedTypes.isNotEmpty) {
                        for (final type in addedTypes) {
                          await pressingServicesTypesService.addModel(type);
                        }
                        final addedModules = await getModules(addedTypes);
                        if (!mounted) return;
                        final typesById = {
                          for (final type in data.types) type.id: type,
                        };
                        for (final type in addedTypes) {
                          typesById[type.id] = type;
                        }

                        final modulesById = {
                          for (final module
                              in data.modules ??
                                  <ModuleConfigurationItemViewModel>[])
                            module.item.viewModel.model.id: module,
                        };
                        for (final module in addedModules) {
                          modulesById[module.item.viewModel.model.id] = module;
                        }

                        setState(() {
                          data.types
                            ..clear()
                            ..addAll(typesById.values);
                          data.modules
                            ?..clear()
                            ..addAll(modulesById.values);
                        });
                      }
                    },
                typeService: getIt<PressingServicesTypesService>(),
                formService: getIt<PressingServicesTypeFormService>(),
              );
            },
          )
        : Widget403();
  }

  Future<ServicesTypesDashboardModel> _loadDashboardData() async {
    final allTypes = await getServiceTypes();
    final dashboardData = await _getDashboardData(allTypes);
    final staticsItems = await getStaticItems(dashboardData);
    final modules = await getModules(allTypes);

    return ServicesTypesDashboardModel(
      staticsItems: staticsItems,
      modules: modules,
      types: allTypes,
    );
  }

  Future<List<LaundryServiceTypeModel>> getServiceTypes() async {
    List<LaundryServiceTypeModel> types = [];
    final savedTypes = await pressingServicesTypesService.allModels();
    types.add(
      LaundryServiceTypeModel(
        id: '0999',
        name: _localizations.pressing_services_types_all_title,
        description: _localizations.pressing_services_types_all_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        colorValue: null,
        iconName: null,
        */
        servicesCount: savedTypes.fold<int>(
          0,
          (total, typ) => total + (typ.servicesCount ?? 0),
        ),
      ),
    );
    types.addAll(savedTypes);

    if (mounted) {
      setState(() {
        selectedType = types[0];
      });
    }
    return types;
  }

  Future<List<ModuleConfigurationItemViewModel>> getModules(
    List<LaundryServiceTypeModel> servicesTypes,
  ) async {
    return servicesTypes
        .map(
          (type) => ModuleConfigurationItemViewModel(
            item: ConfigViewModel(
              title: type.name,
              subtitle: type.description ?? '',
              isActive: type.isActive ?? false,
              onTap: () {},
              config: ConfigType.laundry_service,
              value: '${type.servicesCount}',
              routename: '',
              establishmentType: EstablishmentType.laundry,
              id: type.id,
            ),

            /*
            item: ModuleItem(
              id: type.id,
              name: type.name,
              createdAt: type.createdAt,
              description: type.description,
              isActive: type.isActive,
              model: type,
              /*
              color: type.color,
                    value: '${type.servicesCount}',
              icon: type.icon,
              */
              type: ModuleType.config,
            ),
            */
            valueLabel: AppLocalizations.of(context)!.store_services_title,
            buttonLabel: '',
            options: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context)!.price_type_label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Color(0xFF172554),
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    type.pricingType?.name ?? '',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.red,
                      height: 1.45,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
        .toList();
  }

  Future<List<KpiViewModel>> getStaticItems(
    ServicesTypesDashboardModelData dashboardData,
  ) async {
    return [
      KpiViewModel(
        title: AppLocalizations.of(
          context,
        )!.static_module_item_pressing_services_types_title,
        value: '${dashboardData.totalTypes}',
        kpi: KpiType.service,
      ),
      KpiViewModel(
        title: _localizations.static_module_item_pressing_actifs_title,
        value: '${dashboardData.totalActiveTypes}',
        kpi: KpiType.actifs,
      ),

      KpiViewModel(
        title: _localizations.static_module_item_pressing_inactifs_title,
        value: '${dashboardData.totalInactiveTypes}',
        kpi: KpiType.inactif,
      ),
    ];
  }

  Future<ServicesTypesDashboardModelData> _getDashboardData(
    List<LaundryServiceTypeModel> servicesTypes,
  ) async {
    final actifs = servicesTypes.where((type) => type.isActive == true).length;
    return ServicesTypesDashboardModelData(
      totalTypes: servicesTypes.length,
      totalActiveTypes: actifs,
      totalInactiveTypes: servicesTypes.length - actifs,
    );
  }
}
