import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/incomplete_module_configuration_model.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_page.dart';
import 'package:movegui_admin_panel/widgets/app/empty_widget.dart';
import 'package:movegui_admin_panel/widgets/app/module_configuration_widget.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/dashboard/pressing_kpi_card.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/pressing_incomplete_display_widget.dart';
import 'package:movegui_admin_panel/widgets/section_header_widget.dart';
import 'package:movegui_admin_panel/widgets/util/section_container_widget.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

class PressingDashboardPage extends DashboardPage {
  const PressingDashboardPage({
    super.key,
    required super.stats,
    required super.service,
    required this.configurationModules,
    required this.incompletesPressings,
    required this.staticsItems,
  });
  final List<ModuleConfigurationItemModel> configurationModules;
  final List<IncompleteModuleConfigurationModel<LaundryModel>>
  incompletesPressings;
  final List<ModuleItemViewModel> staticsItems;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DashboardHeader(
          title: AppLocalizations.of(context)!.pressing_dashboard_title,
          subtitle: AppLocalizations.of(context)!.pressing_dashboard_sub_title,
          buttonText: AppLocalizations.of(context)!.btn_add_pressing,
          onPressed: (item) async {
            context.push(RouteConstants.PRESSING_ADD_ROUTE);
          },
        ),
        SizedBox(height: WidgetConstants.sepWidget),

        Expanded(
          child: PressingConfigurationPage(
            modules: configurationModules,
            incompletePressings: incompletesPressings,
            staticsItems: staticsItems,
          ),
        ),
      ],
    );
  }
}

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
    required this.staticsItems,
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
  final List<ModuleItemViewModel> staticsItems;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double padding = Responsive.isMobile(context) ? 12 : 20;
        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStatisticsSection(staticsItems),

              const SizedBox(height: 16),

              SectionContainerWidget(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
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
          ),
        );
      },
    );
  }

  Widget _buildStatisticsSection(List<ModuleItemViewModel> items) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        int columns;
        Responsive.isDesktop(context) ? columns = 5 : columns = 1;
        final width =
            (constraints.maxWidth - (spacing * (columns - 1))) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final item in items)
              SizedBox(
                width: width,
                child: PressingKpiCard(item: item),
              ),
          ],
        );
      },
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
