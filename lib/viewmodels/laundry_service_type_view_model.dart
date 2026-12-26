import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class LaundryServiceTypeViewModel extends ViewModels<LaundryServiceTypeModel> {
  LaundryServiceTypeViewModel({
    required super.title,
    required super.enabled,
    required super.routeName,
    required super.model,
    required this.iconName,
    required this.colorValue,
  });
  final String iconName;
  final String colorValue;

  IconData get icon => switch (iconName) {
    'dry_cleaning' => Icons.dry_cleaning,
    'inventory_2' => Icons.inventory_2,
    'local_laundry_service' => Icons.local_laundry_service,
    'home' => Icons.home,
    'iron' => Icons.iron,
    'bolt' => Icons.bolt,
    'cleaning_services' => Icons.cleaning_services,
    'water_drop' => Icons.water_drop,
    _ => Icons.category,
  };

  Color get color => switch (colorValue) {
    'cyan' => Colors.cyan,
    'red' => Colors.red,
    'amber' => Colors.amber,
    'blue' => Colors.blue,
    'orange' => Colors.orange,
    'deepPurple' => Colors.deepPurple,
    'teal' => Colors.teal,
    'indigo' => Colors.indigo,
    'purple' => Colors.purple,
    _ => Colors.grey,
  };
}
