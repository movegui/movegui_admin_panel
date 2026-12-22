import 'package:flutter/painting.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_config_type.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class ConfigViewModel {
  final ModuleItemViewModel viewModel;
  final ConfigType config;
  final EstablishmentType establishmentType;

  ConfigViewModel._({
    required this.viewModel,
    required this.config,
    required this.establishmentType,
  });

  factory ConfigViewModel({
    required String title,
    required String subtitle,
    required bool isActive,
    required VoidCallback onTap,
    required ConfigType config,
    required String value,
    required String routename,
    required EstablishmentType establishmentType,
    required String id,
  }) => ConfigViewModel._(
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: routename,
      value: value,
      moduleType: ModuleType.config,
      isActive: isActive,
      onTap: onTap,
      subtitle: subtitle,
      id: id,
    ),
    config: config,
    establishmentType: establishmentType,
  );
}
