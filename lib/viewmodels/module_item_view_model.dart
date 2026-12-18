import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/extension/module_type_ui_extension.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';
import 'package:movegui_core/models/model.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class ModuleItemViewModel extends ViewModels<ModuleItem<Model>> {
  ModuleItemViewModel({
    required super.title,
    required super.routeName,
    required String this.value,
    required this.moduleType,
    required bool isActive,
    String? id,
    this.onTap,
    super.subtitle,
    super.tooltipText,
    TextStyle? subtitleTextStyle,
    TextStyle? titleTextStyle,
    super.imageUrl,
  }) : icon = moduleType.icon,
       color = moduleType.color,
       super(
         enabled: isActive,
         model: ModuleItem<Model>(
           type: moduleType,
           id: id ?? moduleType.name,
           name: 'ViewModel_${moduleType.name}',
           createdAt: DateTime.now(),
           description: '',
           isActive: isActive,
         ),
         subtitleTextStyle: subtitleTextStyle?.getTextStyle(),
         titleTextStyle: titleTextStyle?.getTextStyle(),
       );

  final IconData? icon;
  final Color? color;
  final String? value;
  final VoidCallback? onTap;
  final ModuleType moduleType;
}

/*

import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/extension/module_type_ui_extension.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';
import 'package:movegui_core/models/model.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class ModuleItemViewModel extends ViewModels<ModuleItem<Model>> {
  ModuleItemViewModel._({
    required super.title,
    required super.enabled,
    required super.routeName,
    required super.model,
    required this.icon,
    required this.color,
    required this.value,
    required this.moduleType,
    this.onTap,
    super.subtitle,
    super.tooltipText,
    super.subtitleTextStyle,
    super.titleTextStyle,
    super.imageUrl,
  });

  final IconData? icon;
  final Color? color;
  final String? value;
  final VoidCallback? onTap;
  final ModuleType moduleType;

  factory ModuleItemViewModel({
    required String title,
    required String routeName,
    required String value,
    required ModuleType moduleType,
    required bool isActive,
    String? id,
    VoidCallback? onTap,
    String? subtitle,
    String? tooltipText,
    TextStyle? subtitleTextStyle,
    TextStyle? titleTextStyle,
    String? imageUrl,
  }) {
    return ModuleItemViewModel._(
      title: title,
      enabled: isActive,
      routeName: routeName,
      model: ModuleItem<Model>(
        type: moduleType,
        id: id ?? moduleType.name,
        name: 'ViewModel_${moduleType.name}',
        createdAt: DateTime.now(),
        description: '',
        isActive: isActive,
      ),
      value: value,
      icon: moduleType.icon,
      color: moduleType.color,
      onTap: onTap,
      subtitle: subtitle,
      tooltipText: tooltipText,
      subtitleTextStyle: subtitleTextStyle?.getTextStyle(),
      titleTextStyle: titleTextStyle?.getTextStyle(),
      imageUrl: imageUrl,
      moduleType: moduleType,
    );
  }
}
*/
