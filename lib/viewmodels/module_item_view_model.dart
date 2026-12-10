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

  static final String order = 'order';
  static final String customer = 'customer';
  static final String driver = 'driver';
  static final String revenue = 'revenue';
  static final String establishment = 'etablissement';
  static final String activities = 'activities';
  static final String services = 'services';
  static final String settings = 'settings';
}
