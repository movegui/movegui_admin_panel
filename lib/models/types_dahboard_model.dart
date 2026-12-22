import 'package:movegui_admin_panel/viewmodels/kpi_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_core/models/types_model.dart';

class TypesDahboardModel<M extends TypesModel> {
  final List<KpiViewModel>? staticsItems;
  final List<ModuleConfigurationItemViewModel>? modules;
  final List<M> types;

  TypesDahboardModel({
    required this.staticsItems,
    this.modules,
    required this.types,
  });
}
