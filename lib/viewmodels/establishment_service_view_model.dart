import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class EstablishmentServiceViewModel {
  final ModuleItemViewModel viewModel;
  final EstablishmentType establishment;

  EstablishmentServiceViewModel._({
    required this.viewModel,
    required this.establishment,
  });

  factory EstablishmentServiceViewModel({
    required String title,
    required String value,
    required EstablishmentType establishment,
    required String routeName,
    String? subtitle,
    String? tooltipText,
  }) => EstablishmentServiceViewModel._(
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: routeName,
      value: value,
      moduleType: ModuleType.service,
      isActive: int.parse(value) > 0,
      subtitle: subtitle,
      tooltipText: tooltipText,
    ),
    establishment: establishment,
  );
}
