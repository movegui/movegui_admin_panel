import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class ModuleItemViewModel extends ViewModels<ModuleItem> {
  ModuleItemViewModel({
    required super.title,
    required super.enabled,
    required super.routeName,
    required super.model,
    required this.icon,
    required this.color,
    required this.value,
    this.onTap,
  });
  final IconData? icon;
  final Color? color;
  final String? value;
  final VoidCallback? onTap;

  static final String commande = 'commande';
}
