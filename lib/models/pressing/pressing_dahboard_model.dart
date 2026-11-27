


import 'package:movegui_admin_panel/models/incomplete_module_configuration_model.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';
import 'package:movegui_core/models/module_configuration_item_model.dart';

class PressingDashboardModel {
  const PressingDashboardModel({
    required this.configurationModules,
    required this.incompletesPressings,
    required this.staticsItems,
  });

  final List<ModuleConfigurationItemModel> configurationModules;
  final List<IncompleteModuleConfigurationModel<LaundryModel>>
  incompletesPressings;
  final List<ModuleItem> staticsItems;
}