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
    this.id,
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
  final String? id;
}
