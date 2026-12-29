import 'dart:ui';

import 'package:movegui_admin_panel/methods/functions.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';

class EstablishmentViewModel extends ModuleItemViewModel {
  final EstablishmentType type;
  final String adress;
  final String phone;
  final String email;
  final String locality;
  final AdressType adressType;
  final String district;
  final String municipality;

  EstablishmentViewModel._({
    required super.title,
    required super.routeName,
    required super.value,
    required super.isActive,
    required super.id,
    required this.type,
    required this.adress,
    required this.phone,
    required this.email,
    required this.locality,
    required this.adressType,
    required this.district,
    required this.municipality,
    super.onTap,
    super.subtitle,
  }) : super(moduleType: ModuleType.config);

  factory EstablishmentViewModel({
    required String title,
    required String routeName,
    required String value,
    required bool isActive,
    required EstablishmentType type,
    required String adress,
    required String phone,
    required String email,
    required String district,
    required AdressType adressType,
    required String municipality,
    String? id,
    VoidCallback? onTap,
    String? subtitle,
  }) {
    return EstablishmentViewModel._(
      title: title,
      routeName: routeName,
      value: value,
      isActive: isActive,
      id: id,
      onTap: onTap,
      subtitle: subtitle,
      type: type,
      adress: adress,
      phone: phone,
      email: email,
      district: district,
      adressType: adressType,
      municipality: municipality,
      locality: '$district - ${toCommuneName(municipality)} ',
    );
  }
}
