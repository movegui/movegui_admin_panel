import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/config/env_dev.dart';
import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_services_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_services_type_form_service.dart';
import 'package:movegui_admin_panel/services/my_app_functions.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/seed_service.dart';
import 'package:movegui_admin_panel/util/pressing_service_form_controller.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/empty_widget.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_service_type_display_widget.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_service_list_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/model_picker.dart';
import 'package:movegui_admin_panel/widgets/util/search_filter_row.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/widget/button/button_widget.dart';

class PressingServiceDisplayWidget extends StatefulWidget {
  const PressingServiceDisplayWidget({
    super.key,
    required this.services,
    required this.title,
    required this.subTitle,
    required this.onRegister,
    required this.onDelete,
    required this.onChangeStatus,
  });
  final List<LaundryCatalogItemModel> services;
  final String title;
  final String subTitle;
  final void Function(List<LaundryCatalogItemModel>? newServices) onRegister;
  final void Function(int index) onDelete;
  final void Function(int index) onChangeStatus;

  @override
  State<PressingServiceDisplayWidget> createState() =>
      PressingServiceDisplayWidgetState();
}

class PressingServiceDisplayWidgetState
    extends State<PressingServiceDisplayWidget> {
  String searchText = '';
  LaundryServiceTypeModel? selectedType;

  late List<PressingServiceFormController> formControllers = [];
  late SeedService seedService;
  late PressingServicesFormService servicesFormService;
  late PressingServicesTypeFormService servicesTypeFormService;
  late List<LaundryServiceTypeModel> allServiceTypes = [];
  late PressingServiceFormController defaultController;
  final addServicesKey = GlobalKey<PressingServiceListWidgetState>();

  @override
  void initState() {
    super.initState();

    servicesFormService = getIt<PressingServicesFormService>();
    servicesTypeFormService = getIt<PressingServicesTypeFormService>();
    seedService = getIt<SeedService>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadServiceTypes();
    });
  }

  Future<PressingServiceFormController> _addEmptyFormController({
    LaundryServiceTypeModel? type,
  }) async {
    final formController = seedService.api.env is EnvDev
        ? await servicesFormService.getFormController(
            await seedService.getGeneratedPressingService(),
          )
        : PressingServiceFormController();

    formController.serviceType =
        type ??
        (selectedType?.id != '0999'
            ? selectedType ??
                  LaundryServiceTypeModel(
                    id: '003',
                    name: AppLocalizations.of(
                      context,
                    )!.pressing_service_dry_cleaning,
                    description: AppLocalizations.of(
                      context,
                    )!.pressing_service_dry_cleaning_descrip,
                    pricingType: PricingType.fixed,
                    createdAt: DateTime.now(),
                    isActive: true,
                    /*
                    iconName: 'local_laundry_service',
                    colorValue: 'teal',
                    */
                  )
            : LaundryServiceTypeModel(
                id: '003',
                name: AppLocalizations.of(
                  context,
                )!.pressing_service_dry_cleaning,
                description: AppLocalizations.of(
                  context,
                )!.pressing_service_dry_cleaning_descrip,
                pricingType: PricingType.fixed,
                createdAt: DateTime.now(),
                isActive: true,
                /*
                iconName: 'local_laundry_service',
                colorValue: 'teal',
                */
              ));
    _trackFormController(formController);
    return formController;
  }

  void _trackFormController(PressingServiceFormController formController) {
    if (!formControllers.contains(formController)) {
      formControllers.add(formController);
    }
  }

  Future<void> _loadServiceTypes() async {
    allServiceTypes.add(
      LaundryServiceTypeModel(
        id: '0999',
        name: AppLocalizations.of(context)!.pressing_services_types_all_title,
        description: AppLocalizations.of(
          context,
        )!.pressing_services_types_all_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        colorValue: null,
        iconName: null,
        */
      ),
    );
    allServiceTypes.addAll(
      await AppConstants.getPressingServicesTypes(context),
    );

    if (mounted) {
      setState(() {
        selectedType = allServiceTypes[0];
      });
    }
  }

  List<LaundryCatalogItemModel> _servicesForType(LaundryServiceTypeModel type) {
    final normalizedSearch = searchText.trim().toLowerCase();

    return widget.services.where((service) {
      final matchesType = service.serviceType.id == type.id;
      final matchesSelectedType =
          selectedType == null ||
          selectedType!.id == '0999' ||
          selectedType!.id == type.id;
      final matchesSearch =
          normalizedSearch.isEmpty ||
          service.name.toLowerCase().contains(normalizedSearch);

      return matchesType && matchesSelectedType && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 6),
        DashboardHeader(
          title: widget.title,
          subtitle: widget.subTitle,
          onPressed: () async {
            final controllers = [await _addEmptyFormController()];
            await showPressingServiceWidget(
              controllers: controllers,
              dialogContext: context,
            );
          },
          buttonText: AppLocalizations.of(context)!.btn_create,
          actions: [
            OutlinedButton.icon(
              onPressed: _manageServiceTypes,
              icon: const Icon(Icons.category_outlined),
              label: Text(AppLocalizations.of(context)!.btn_types_services),

              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Theme.of(context).primaryColor),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: WidgetConstants.sepWidget),
        _buildFilters(context),
        const SizedBox(height: WidgetConstants.sepWidget),
        _buildServiceTypes(context),
      ],
    );
  }

  Widget registerButton(
    BuildContext dialogContext,
    List<PressingServiceFormController> controllers,
  ) {
    return ButtonWidget(
      onPressed: (item) async {
        if (!validateAllServices(controllers)) return;
        final newServices = await servicesFormService.getModels(controllers);
        if (!mounted) return;
        widget.onRegister.call(newServices);
        setState(() {});
        dialogContext.pop();
      },
      buttonItem: WidgetInfo(
        title: CoreLocalizations.of(dialogContext)!.btn_register_label,
        enabled: true,
        routeName: '',
      ),
      icon: Icon(Icons.save),
      textStyle: Theme.of(dialogContext).textTheme.displayMedium,
    );
  }

  bool validateAllServices(List<PressingServiceFormController> controllers) {
    var allValid = true;
    for (final controller in controllers) {
      if (!controller.isValid()) {
        allValid = false;
      }
    }
    return allValid;
  }

  Widget cancelButton(BuildContext dialogContext) {
    return ButtonWidget(
      onPressed: (item) async {
        dialogContext.pop();
      },
      buttonItem: WidgetInfo(
        title: CoreLocalizations.of(context)!.btn_cancel_label,
        enabled: true,
        routeName: '',
      ),
      icon: Icon(Icons.cancel),
      textStyle: Theme.of(context).textTheme.displayMedium,
    );
  }

  Widget _buildFilters(BuildContext context) {
    return SearchFilterRow(
      hintText: AppLocalizations.of(
        context,
      )!.pressing_service_search_hinterText,
      onSearchChanged: (value) {
        setState(() {
          searchText = value;
        });
      },
      filter: ModelPicker<LaundryServiceTypeModel>(
        selectedModel: selectedType,
        models: allServiceTypes,
        onSelectedModelChange: (LaundryServiceTypeModel? value) {
          setState(() {
            selectedType = value!;
          });
        },
      ),
    );
  }

  Widget _buildServiceTypes(BuildContext context) {
    final visibleTypes = allServiceTypes.where((type) {
      if (selectedType != null &&
          type.id != selectedType?.id &&
          selectedType?.id != '0999') {
        return false;
      }
      return _servicesForType(type).isNotEmpty;
    }).toList();

    if (visibleTypes.isEmpty) {
      return EmptyWidget(
        title: AppLocalizations.of(context)!.pressing_service_empty_title,
        subtitle: AppLocalizations.of(context)!.pressing_service_empty_subtitle,
        icon: Icons.local_laundry_service_outlined,
      );
      //  _buildEmptyState();
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: visibleTypes.length,
      separatorBuilder: (_, _) => const SizedBox(height: 20),
      itemBuilder: (context, index) {
        final type = visibleTypes[index];
        final typeServices = _servicesForType(type);

        return PressingServiceTypeDisplayWidget(
          serviceType: type,
          services: typeServices,
          primaryColor: Theme.of(context).primaryColor,
          onAdd: () => _createService(serviceType: type, context: context),
          onEdit: _editService,
          onDelete: (service) async => _deleteService(context, service),
          onChangeStatus: _changeServiceStatus,
        );
      },
    );
  }

  Future<void> showPressingServiceWidget({
    required List<PressingServiceFormController> controllers,
    LaundryServiceTypeModel? type,
    required BuildContext dialogContext,
  }) async {
    MyAppFunctions.showMoveguiDialog(
      dialogContext,
      PressingServiceListWidget(
        key: addServicesKey,
        formControllers: controllers,
        onFormControllerAdded: (PressingServiceFormController value) {},
        selectedServiceType:
            type ?? (selectedType?.id == '0999' ? null : selectedType),
        onStatusChanged: (index, status) {
          setState(() {
            controllers[index].active = status;
          });
        },
      ),
      Theme.of(dialogContext).colorScheme.surface,
      [
        Row(
          children: [
            Expanded(child: cancelButton(dialogContext)),
            SizedBox(width: WidgetConstants.sepWidgetWidth * 2),
            Expanded(child: registerButton(dialogContext, controllers)),
          ],
        ),
      ],
    );
  }

  Future<void> _createService({
    LaundryServiceTypeModel? serviceType,
    required BuildContext context,
  }) async {
    showPressingServiceWidget(
      controllers: [await _addEmptyFormController(type: serviceType)],
      type: serviceType,
      dialogContext: context,
    );
  }

  Future<void> _editService(LaundryCatalogItemModel service) async {
    showPressingServiceWidget(
      controllers: [await servicesFormService.getFormController(service)],
      type: service.serviceType,
      dialogContext: context,
    );
  }

  Future<void> _deleteService(
    BuildContext dialogContext,
    LaundryCatalogItemModel service,
  ) async {
    final result = await MyAppFunctions.showConfirmationDialog(
      context: context,
      title: AppLocalizations.of(context)!.delete_pressing_service_title,
      question: AppLocalizations.of(context)!.delete_pressing_service_question,
    );
    if (result) {
      final index = widget.services
          .indexWhere((serv) => serv.id == service.id)
          .toInt();
      if (index == -1) {
        return;
      }
      widget.onDelete.call(index);
      setState(() {});
    }
  }

  void _changeServiceStatus(LaundryCatalogItemModel service) {
    final index = widget.services
        .indexWhere((serv) => serv.id == service.id)
        .toInt();
    if (index == -1) {
      return;
    }
    widget.onChangeStatus.call(index);
    setState(() {});
    debugPrint('Change status: ${service.name}');
  }

  void _manageServiceTypes() {
    debugPrint('Manage service types');
  }
}
