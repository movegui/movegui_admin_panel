import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/config_view_model.dart';

class ModuleConfigurationItemViewModel {
  const ModuleConfigurationItemViewModel({
    required this.item,
    required this.valueLabel,
    required this.buttonLabel,
    this.options,
  });

  final ConfigViewModel item;
  final String valueLabel;
  final String buttonLabel;
  final List<Widget>? options;
}
