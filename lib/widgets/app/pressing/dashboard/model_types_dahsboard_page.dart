import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/config/env_dev.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/error/message_widget.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/form_services/form_service.dart';
import 'package:movegui_admin_panel/services/my_app_functions.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/seed_service.dart';
import 'package:movegui_admin_panel/services/types_service.dart';
import 'package:movegui_admin_panel/util/form_controller.dart';
import 'package:movegui_admin_panel/util/pressing_service_type_form_controller.dart';
import 'package:movegui_admin_panel/viewmodels/kpi_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_page.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_service_type_list_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/model_picker.dart';
import 'package:movegui_admin_panel/widgets/app/shared/type_configuration_page.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/container_widget.dart';
import 'package:movegui_admin_panel/widgets/util/button_widget.dart';
import 'package:movegui_admin_panel/widgets/util/search_filter_row.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:movegui_core/models/types_model.dart';
import 'package:movegui_core/models/widget_info.dart';

class ModelTypesDahsboardPage<
  M extends TypesModel,
  S extends TypesService<M>,
  F extends FormController<M>,
  FS extends FormService<M, F>
>
    extends StatelessWidget {
  const ModelTypesDahsboardPage({
    super.key,
    required this.stats,
    required this.service,
    required this.staticsItems,
    required this.modules,
    required this.types,
    required this.selectedType,
    required this.onTypeChange,
    required this.onSearchChanged,
    required this.onEdit,
    required this.onDelete,
    required this.onChangeStatus,
    required this.onRegister,
    required this.typeService,
    required this.formService,
  });
  final List<KpiViewModel> staticsItems;
  final List<ModuleConfigurationItemViewModel> modules;
  final List<M> types;
  final M selectedType;
  final ValueChanged<M?> onTypeChange;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<ModuleConfigurationItemViewModel>? onEdit;
  final ValueChanged<ModuleConfigurationItemViewModel>? onDelete;
  final ValueChanged<ModuleConfigurationItemViewModel>? onChangeStatus;
  final ValueChanged<List<PressingServiceTypeFormController>> onRegister;
  final DashbordProgressionDataModel stats;
  final DashboardService service;
  final S typeService;
  final FS formService;

  @override
  Widget build(BuildContext context) {
    return DashboardPage(
      stats: stats,
      service: service,
      title: AppLocalizations.of(context)!.pressing_services_types_title,
      subtitle: AppLocalizations.of(context)!.pressing_services_types_subtitle,
      buttonText: AppLocalizations.of(context)!.btn_add_pressing_service_type,
      onPress: () async {
        final seedService = getIt<SeedService>();
        final formController = PressingServiceTypeFormController();
        LaundryServiceTypeModel? serviceTypeDataTest;

        if (seedService.api.env is EnvDev) {
          serviceTypeDataTest = await seedService.generatePressingTypeModel();
          formController.setData(serviceTypeDataTest);
        }
        await showPressingServicTypeeWidget(
          controllers: [formController],
          dialogContext: context,
        );
      },
      navigationBar: _buildFilters(context),
      pageContent: TypesConfigurationPage<M>(
        staticsItems: staticsItems,
        modules: modules,
        types: types,
        stats: stats,
        service: service,
        selectedType: selectedType,
        onEdit: (value) async {
          final model = await typeService.getModelById(
            value.item.viewModel.id ?? '',
          );
          final formController = await formService.getFormController(model);
          showPressingServicTypeeWidget(
            controllers: [formController as PressingServiceTypeFormController],
            dialogContext: context,
          );
        },

        onDelete: (value) {
          MessageWidget.errorMessage(
            context,
            AppLocalizations.of(context)!.deactivate_button_title,
            AppLocalizations.of(context)!.deactivate_button_message,
            Icon(Icons.error, color: AppColors.error),
            FlushbarPosition.TOP,
          );
        },

        onChangeStatus: onChangeStatus,
      ),
    );

    /*
    return Column(
      children: [
        DashboardHeader(
          title: AppLocalizations.of(context)!.pressing_services_types_title,
          subtitle: AppLocalizations.of(
            context,
          )!.pressing_services_types_subtitle,
          buttonText: AppLocalizations.of(
            context,
          )!.btn_add_pressing_service_type,
          onPressed: () async {
            final seedService = getIt<SeedService>();
            final formController = PressingServiceTypeFormController();
            LaundryServiceTypeModel? serviceTypeDataTest;

            if (seedService.api.env is EnvDev) {
              serviceTypeDataTest = await seedService
                  .generatePressingTypeModel();
              formController.setData(serviceTypeDataTest);
            }
            showPressingServicTypeeWidget(
              controllers: [formController],
              dialogContext: context,
            );
          },
        ),
        SizedBox(height: WidgetConstants.sepWidget),

        _buildFilters(context),
        const SizedBox(height: WidgetConstants.sepWidget),

        Expanded(
          child: TypesConfigurationPage<M>(
            staticsItems: staticsItems,
            modules: modules,
            types: types,
            stats: stats,
            service: service,
            selectedType: selectedType,
            onEdit: (value) async {
              final pressingServicesTypeFormService =
                  getIt<PressingServicesTypeFormService>();
               
              final formController = await pressingServicesTypeFormService
                  .getFormController(
                    (value as ModuleConfigurationItemViewModel)
                        .item.model! as LaundryServiceTypeModel,
                  );
              showPressingServicTypeeWidget(
                controllers: [formController],
                dialogContext: context,
              );
            },
            onDelete: (value) {
              MessageWidget.errorMessage(
                context,
                AppLocalizations.of(context)!.deactivate_button_title,
                AppLocalizations.of(context)!.deactivate_button_message,
                Icon(Icons.error, color: AppColors.error),
                FlushbarPosition.TOP,
              );
            },
            onChangeStatus: onChangeStatus,
          ),
        ),
      ],
    );
    */
  }

  Future<void> showPressingServicTypeeWidget({
    required List<PressingServiceTypeFormController> controllers,
    LaundryServiceTypeModel? type,
    required BuildContext dialogContext,
  }) async {
    MyAppFunctions.showMoveguiDialog(
      dialogContext,
      PressingServiceTypeListWidget(
        //  key: addServicesKey,
        formControllers: controllers,
        onStatusChanged: (index, status) {
          controllers[index].isActive = status;
        },
      ),
      Theme.of(dialogContext).colorScheme.surface,
      [
        Row(
          children: [
            Expanded(child: cancelButton(dialogContext)),
            SizedBox(width: WidgetConstants.sepWidgetWidth * 2),
            Expanded(
              child: registerButton(
                dialogContext: dialogContext,
                controllers: controllers,
                onRegister: (values) {
                  onRegister.call(values);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget registerButton({
    required BuildContext dialogContext,
    required List<PressingServiceTypeFormController> controllers,
    required ValueChanged<List<PressingServiceTypeFormController>> onRegister,
  }) {
    return ButtonWidget(
      onPressed: (item) async {
        if (!validateAllServices(controllers)) return;
        onRegister.call(controllers);
        dialogContext.pop();
      },
      buttonItem: WidgetInfo(
        title: AppLocalizations.of(dialogContext)!.btn_register_label,
        enabled: true,
        routeName: '',
      ),
      icon: Icon(Icons.save),
      textStyle: Theme.of(dialogContext).textTheme.displayMedium,
    );
  }

  bool validateAllServices(
    List<PressingServiceTypeFormController> controllers,
  ) {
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
        title: AppLocalizations.of(dialogContext)!.btn_cancel_label,
        enabled: true,
        routeName: '',
      ),
      icon: Icon(Icons.cancel),
      textStyle: Theme.of(dialogContext).textTheme.displayMedium,
    );
  }

  Widget _buildFilters(BuildContext context) {
    return ContainerWidget(
      child: SearchFilterRow(
        hintText: AppLocalizations.of(
          context,
        )!.pressing_service_type_search_hinterText,
        onSearchChanged: onSearchChanged,
        filter: ModelPicker<M>(
          selectedModel: selectedType,
          onSelectedModelChange: onTypeChange,
          models: types,
        ),
      ),
    );
  }
}
