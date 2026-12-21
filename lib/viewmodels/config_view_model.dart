import 'package:flutter/painting.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_config_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class ConfigViewModel extends ModuleItemViewModel {
  final ConfigType config;

  ConfigViewModel._({
    required this.config,
    required super.title,
    required super.routeName,
    required super.value,
    required super.moduleType,
    required super.isActive,
    super.onTap,
    super.subtitle,
  });

  factory ConfigViewModel({
    required String title,
    required String subtitle,
    required bool isActive,
    required VoidCallback onTap,
    required ConfigType config,
  }) => ConfigViewModel._(
    title: title,
    routeName: '',
    value: '',
    moduleType: ModuleType.config,
    isActive: isActive,
    onTap: onTap,
    subtitle: subtitle,
    config: config,
  );
}
