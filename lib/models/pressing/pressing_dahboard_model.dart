import 'package:movegui_admin_panel/models/incomplete_module_configuration_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

class PressingDashboardModel {
  const PressingDashboardModel({
    required this.configurationModules,
    required this.incompletesPressings,
    required this.staticsItems,
  });

  final List<ModuleConfigurationItemModel> configurationModules;
  final List<IncompleteModuleConfigurationModel<LaundryModel>>
  incompletesPressings;
  final List<ModuleItemViewModel> staticsItems;
}
