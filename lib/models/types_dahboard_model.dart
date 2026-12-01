import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/models/types_model.dart';

class TypesDahboardModel<M extends TypesModel> {
  final List<ModuleItemViewModel>? staticsItems;
  final List<ModuleConfigurationItemModel<M>>? modules;
  final List<M> types;

  TypesDahboardModel({
    required this.staticsItems,
    this.modules,
    required this.types,
  });
}
