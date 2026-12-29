import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/user/user_model.dart';

abstract class IUserService {
  Future<UserModel?> getByUsername(String username);
  Future<UserModel?> registerWithEmail(
    BuildContext context,
    String email,
    String password,
  );
  Future<void> update(UserModel model);
  Future<UserModel?> getByEmail(String email);
  Future<void> setUserRole(BuildContext context, String uid, String role);

  Future<UserModel?> createUser(
    String email,
    String password,
    String role,
    String firstName,
    String lastName,
    List<AddressModel> adresses,
    String phone,
    String gender,
    DateTime birthDate,
  );
  Future<UserModel?> initializeCreatedUser(
    String uuid,
    String email,
    String password,
    UserRole role,
    String firstName,
    String lastName,
    List<AddressModel> adresses,
    String phone,
    String gender,
    DateTime birthDate,
  );

  Future<List<UserModel>> getAllModelsByRole(UserRole role);
  Future<UserModel?> createUserWithoutPassword(
    String email,
    UserRole role,
    String firstName,
    String lastName,
    List<AddressModel> adresses,
    String phone,
    String gender,
    DateTime birthDate,
  );

  Future<UserModel?> initializeCreatedUserWithLink(
    String uuid,
    String email,
    String? resetLink,
    UserRole role,
    String firstName,
    String lastName,
    List<AddressModel?> addresses,
    String phone,
    String gender,
    DateTime birthDate,
  );
}
