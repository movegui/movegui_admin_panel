import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/enum/enum_user_role.dart';

class UserViewModel extends ModuleItemViewModel {
  final String firstname;
  final String lastname;
  final String email;
  final String phone;
  final UserRole role;

  UserViewModel._({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.phone,
    required this.role,
    required super.title,
    required super.routeName,
    required super.value,
    required super.moduleType,
    required super.isActive,
    required super.id,
  });

  factory UserViewModel({
    required String firstname,
    required String lastname,
    required String email,
    required String phone,
    required UserRole role,
    required String id,
    required bool isActive,
  }) => UserViewModel._(
    firstname: firstname,
    lastname: lastname,
    email: email,
    phone: phone,
    role: role,
    title: '$firstname $lastname',
    routeName: '',
    value: id,
    moduleType: ModuleType.config,
    isActive: isActive,
    id: id,
  );

  factory UserViewModel.fromJson(Map<String, dynamic> json) => UserViewModel._(
    firstname: json['firstname'] ?? 'Amadou',
    lastname: json['lastname'] ?? 'Dieng',
    email: json['email'] ?? 'No Email',
    phone: json['phone'] ?? 'No Phone',
    role: UserRole.values.firstWhere(
      (role) => role.name == json['role'] as String,
      orElse: () => UserRole.Guest,
    ),
    id: json['id'] ?? '',
    isActive: json['isActive'] ?? false,
    title: '$json[\'firstname\'] $json[\'lastname\']',
    routeName: json['routeName'] ?? '',
    value: json['id'] ?? '',
    moduleType: ModuleType.config,
  );
}
