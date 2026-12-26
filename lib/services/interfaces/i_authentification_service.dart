import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/models/user/user_model.dart';

abstract class IAuthentificationService {
  Future<UserModel?> getCurrentUser(BuildContext context, WidgetRef? ref);
  bool isAuthorize(UserModel? user, Set<PlatformPermission> permissions);
  Future<bool> isSuperUser(BuildContext context, WidgetRef ref);
  Future<void> signOut(WidgetRef ref);
  Future<List<UserModel?>> getSuperAdmins();
  Future<bool> isAdmin(BuildContext context, WidgetRef ref);
  Future<UserModel?> getCurrentUserByMail(String email, WidgetRef ref);
}
