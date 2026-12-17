
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_kpi_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class KpiViewModel {
  final ModuleItemViewModel viewModel;
  final KpiType kpi;
  KpiViewModel._({required this.viewModel, required this.kpi});

  factory KpiViewModel({
    required String title,
    required String value,
    required KpiType kpi,
    String? subtitle,
    String? tooltipText,
  }) => KpiViewModel._(
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: '',
      value: value,
      moduleType: ModuleType.kpi,
      isActive: true,
      subtitle: subtitle,
      tooltipText: tooltipText,
    ),
    kpi: kpi,
  );
}
