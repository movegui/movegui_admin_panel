import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/models/incomplete_module_configuration_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_page.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/empty_widget.dart';
import 'package:movegui_admin_panel/widgets/app/module_configuration_widget.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_incomplete_display_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/kpis_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/container_widget.dart';
import 'package:movegui_admin_panel/widgets/section_header_widget.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

class PressingDashboardPage extends StatelessWidget {
  const PressingDashboardPage({
    super.key,
    required this.stats,
    required this.service,
    required this.configurationModules,
    required this.incompletesPressings,
    this.onAddPressing,
    this.onManagePressings,
    this.onConfigureServices,
    this.onConfigureOpeningHours,
    this.onConfigureDelivery,
    this.onConfigurePressing,
  });
  final List<ModuleConfigurationItemViewModel> configurationModules;
  final List<IncompleteModuleConfigurationModel<LaundryModel>>
  incompletesPressings;
  final DashbordProgressionDataModel stats;
  final DashboardService service;
  final VoidCallback? onAddPressing;
  final VoidCallback? onManagePressings;
  final VoidCallback? onConfigureServices;
  final VoidCallback? onConfigureOpeningHours;
  final VoidCallback? onConfigureDelivery;
  final ValueChanged<IncompleteModuleConfigurationModel<LaundryModel>>?
  onConfigurePressing;

  @override
  Widget build(BuildContext context) {
    return DashboardPage(
      stats: stats,
      service: service,
      title: AppLocalizations.of(context)!.pressing_dashboard_title,
      subtitle: AppLocalizations.of(context)!.pressing_dashboard_sub_title,
      onPress: () async {
        context.push(RouteConstants.PRESSING_ADD_ROUTE);
      },
      pageContent: DashboardContentPage(
        stats: stats,
        service: service,
        childrens: [
          KpisContentPage(stats: stats),
          SizedBox(height: WidgetConstants.sepWidget),
          ContainerWidget(
            child: ModuleConfigurationWidget(
              onManagePressings: onManagePressings,
              onConfigureServices: onConfigureServices,
              onConfigureOpeningHours: onConfigureOpeningHours,
              onConfigureDelivery: onConfigureDelivery,
              modules: configurationModules,
            ),
          ),
          SizedBox(height: WidgetConstants.sepWidget),

          ContainerWidget(
            child: incompletesPressings.isEmpty
                ? EmptyWidget(
                    title: AppLocalizations.of(
                      context,
                    )!.module_configuration_to_complete_title,
                    subtitle: AppLocalizations.of(
                      context,
                    )!.pressing_incomplete_no_problem_subtitle,
                  )
                : _buildIcompleteSection(incompletesPressings, context),
          ),
        ],
      ),
    );

    /*

    return Column(
      children: [
        DashboardHeader(
          title: AppLocalizations.of(context)!.pressing_dashboard_title,
          subtitle: AppLocalizations.of(context)!.pressing_dashboard_sub_title,
          buttonText: AppLocalizations.of(context)!.btn_add_pressing,
          onPressed: () async {
            context.push(RouteConstants.PRESSING_ADD_ROUTE);
          },
        ),
        SizedBox(height: WidgetConstants.sepWidget),

        NavigationBarWidget(),

        Expanded(
          child: PageContainer(
            child: DashboardContentPage(
              stats: stats,
              service: service,
              childrens: [KpisContentPage(stats: stats)],
            ),

            /*
            PressingConfigurationPage(
              modules: configurationModules,
              incompletePressings: incompletesPressings,
            ),
            */
          ),
        ),
      ],
    );
    */
  }

  Widget _buildIcompleteSection(
    List<IncompleteModuleConfigurationModel<LaundryModel>> items,
    BuildContext context,
  ) {
    return Column(
      children: [
        SectionHeaderWidget(
          title: AppLocalizations.of(
            context,
          )!.module_configuration_to_complete_title,
          subtitle: AppLocalizations.of(context)!
              .module_configuration_to_complete_subtitle(
                AppLocalizations.of(context)!.module_pressing_name,
              ),
        ),

        PressingIncompleteDisplayWidget(items: items),
      ],
    );
  }
}

/*

class PressingConfigurationPage extends StatelessWidget {
  const PressingConfigurationPage({
    super.key,
    required this.incompletePressings,
    this.onAddPressing,
    this.onManagePressings,
    this.onConfigureServices,
    this.onConfigureOpeningHours,
    this.onConfigureDelivery,
    this.onConfigurePressing,
    required this.modules,
  });

  final List<IncompleteModuleConfigurationModel<LaundryModel>>
  incompletePressings;
  final List<ModuleConfigurationItemModel> modules;
  final VoidCallback? onAddPressing;
  final VoidCallback? onManagePressings;
  final VoidCallback? onConfigureServices;
  final VoidCallback? onConfigureOpeningHours;
  final VoidCallback? onConfigureDelivery;
  final ValueChanged<IncompleteModuleConfigurationModel<LaundryModel>>?
  onConfigurePressing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ContainerWidget(
          child: ModuleConfigurationWidget(
            onManagePressings: onManagePressings,
            onConfigureServices: onConfigureServices,
            onConfigureOpeningHours: onConfigureOpeningHours,
            onConfigureDelivery: onConfigureDelivery,
            modules: modules,
          ),
        ),

        const SizedBox(height: 16),

        SectionContainerWidget(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
          child: incompletePressings.isEmpty
              ? EmptyWidget(
                  title: AppLocalizations.of(
                    context,
                  )!.module_configuration_to_complete_title,
                  subtitle: AppLocalizations.of(
                    context,
                  )!.pressing_incomplete_no_problem_subtitle,
                )
              : _buildIcompleteSection(incompletePressings, context),
        ),
      ],
    );
  }

  Widget _buildIcompleteSection(
    List<IncompleteModuleConfigurationModel<LaundryModel>> items,
    BuildContext context,
  ) {
    return Column(
      children: [
        SectionHeaderWidget(
          title: AppLocalizations.of(
            context,
          )!.module_configuration_to_complete_title,
          subtitle: AppLocalizations.of(context)!
              .module_configuration_to_complete_subtitle(
                AppLocalizations.of(context)!.module_pressing_name,
              ),
        ),

        PressingIncompleteDisplayWidget(items: items),
      ],
    );
  }
}
*/
