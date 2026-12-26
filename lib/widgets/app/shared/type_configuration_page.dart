import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/viewmodels/kpi_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/module_configuration_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/kpi_card.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/container_widget.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:movegui_core/models/types_model.dart';

class TypesConfigurationPage<M extends TypesModel> extends StatelessWidget {
  const TypesConfigurationPage({
    super.key,
    this.selectedTypes,
    required this.staticsItems,
    required this.modules,
    required this.types,
    required this.stats,
    required this.service,
    required this.selectedType,
    required this.onEdit,
    required this.onDelete,
    required this.onChangeStatus,
  });

  final List<LaundryServiceTypeModel>? selectedTypes;
  final List<KpiViewModel> staticsItems;
  final List<ModuleConfigurationItemViewModel> modules;
  final List<M> types;
  final DashboardModelData stats;
  final DashboardService service;
  final M? selectedType;
  final ValueChanged<ModuleConfigurationItemViewModel>? onEdit;
  final ValueChanged<ModuleConfigurationItemViewModel>? onDelete;
  final ValueChanged<ModuleConfigurationItemViewModel>? onChangeStatus;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double padding = Responsive.isMobile(context) ? 2 : 3;
        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStatisticsSection(staticsItems),
              const SizedBox(height: WidgetConstants.sepWidget),
              ContainerWidget(
                child: ModuleConfigurationWidget(
                  modules: modules,
                  withAction: true,
                  onEdit: onEdit,
                  onDelete: onDelete,
                  onChangeStatus: onChangeStatus,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatisticsSection(List<KpiViewModel> items) {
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
                child: KpiCard(item: item, progress: 0.0),
              ),
          ],
        );
      },
    );
  }
}
