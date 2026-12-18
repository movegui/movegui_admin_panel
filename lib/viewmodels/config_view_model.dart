import 'package:flutter/painting.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_config_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class ConfigViewModel {
  final ModuleItemViewModel viewModel;
  final ConfigType config;

  ConfigViewModel._({required this.viewModel, required this.config});

  factory ConfigViewModel({
    required String title,
    required String subtitle,
    required bool isActive,
    required VoidCallback onTap,
    required ConfigType config,
  }) => ConfigViewModel._(
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: '',
      value: '',
      moduleType: ModuleType.service,
      isActive: isActive,
      onTap: onTap,
      subtitle: subtitle,
    ),
    config: config,
  );
}
