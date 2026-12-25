import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/adress_model.dart';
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
  Future<void> signOut(WidgetRef ref);
  Future<UserModel?> getCurrentUser(BuildContext context, WidgetRef? ref);
  Future<List<UserModel?>> getSuperAdmins();
  //Future<void> setAdminRole(BuildContext context, String uid);
  Future<void> setUserRole(BuildContext context, String uid, String role);
  bool isAuthorize(UserModel? user, Set<PlatformPermission> permissions);
  Future<bool> isSuperUser(BuildContext context, WidgetRef ref);
  Future<UserModel?> getCurrentUserByMail(String email, WidgetRef ref);
  Future<UserModel?> createUser(
    String email,
    String password,
    String role,
    String firstName,
    String lastName,
    List<AdressModel> adresses,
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
    List<AdressModel> adresses,
    String phone,
    String gender,
    DateTime birthDate,
  );
  Future<bool> isAdmin(BuildContext context, WidgetRef ref);
  Future<List<UserModel>> getAllModelsByRole(UserRole role);
  Future<UserModel?> createUserWithoutPassword(
    String email,
    UserRole role,
    String firstName,
    String lastName,
    List<AdressModel> adresses,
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
    List<AdressModel?> addresses,
    String phone,
    String gender,
    DateTime birthDate,
  );
}
