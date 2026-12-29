import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class AdressViewModel extends ModuleItemViewModel {
  final AdressType type;
  final bool isDefault;
  final String district;
  final String mucipality;

  AdressViewModel._({
    required super.title,
    required super.routeName,
    required super.value,
    required super.moduleType,
    required super.isActive,
    required this.type,
    required this.isDefault,
    required this.district,
    required this.mucipality,
  });

  factory AdressViewModel({
    required String adress,
    required bool isDefault,
    required AdressType type,
    required String district,
    required String municipality,
    required String id,
    required bool isActive,
  }) => AdressViewModel._(
    title: adress,
    routeName: '',
    value: id,
    moduleType: ModuleType.config,
    isActive: isActive,
    type: type,
    isDefault: isDefault,
    district: district,
    mucipality: municipality,
  );
}
