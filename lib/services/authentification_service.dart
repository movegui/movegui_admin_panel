import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/exception/app_exception.dart';
import 'package:movegui_admin_panel/extension/user_role_permissions.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/services/api_service.dart';
import 'package:movegui_admin_panel/services/interfaces/i_authentification_service.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/user/user_access_role.dart';
import 'package:movegui_core/models/user/user_model.dart';

class AuthentificationService implements IAuthentificationService {
  final ApiService api;
  final UserService userService;
  AuthentificationService({required this.api, required this.userService});

  @override
  Future<UserModel?> getCurrentUser(
    BuildContext context,
    WidgetRef? ref,
  ) async {
    try {
      if (ref != null) {
        final currentUser = ref.watch(userProviderState).user;
        if (currentUser != null) return currentUser;
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          final userModel = await userService.getModelById(user.uid);
          if (userModel.id == user.uid) {
            final idTokenResult = await user.getIdTokenResult(true);
            final jsons = idTokenResult.claims?['accesses'];

            final accesses = (jsons as List<dynamic>? ?? [])
                .map(
                  (json) => UserAccessModel.fromJson(
                    Map<String, dynamic>.from(json as Map),
                  ),
                )
                .toSet();
            if (accesses.isNotEmpty) {
              final hasInvalidAccess = accesses.any(
                (claimAccess) => !userModel.accesses.any(
                  (userAccess) =>
                      userAccess.organization == claimAccess.organization &&
                      userAccess.role == claimAccess.role &&
                      userAccess.establishmentId == claimAccess.establishmentId,
                ),
              );

              if (hasInvalidAccess) {
                return null;
              }
            }
            ref.read(userProviderState).setUser(userModel);
            return userModel;
          }
        }
      }
    } on NotDataFoundException catch (e) {
      Text('No Data found');
      throw NotDataFoundException(message: e.message);
    }

    return null;
  }

  @override
  bool isAuthorize(UserModel? user, Set<PlatformPermission> permissions) {
    if (user == null) return false;

    const authorizedRoles = {
      UserRole.SuperAdmin,
      UserRole.Admin,
      UserRole.Employe,
      UserRole.Support,
    };

    final roles = {user.role, ...user.roles};
    final userPermissions = roles
        .where((role) => authorizedRoles.contains(role))
        .expand((role) => role.permissions)
        .toSet();

    return userPermissions.containsAll(permissions);
  }

  @override
  Future<List<UserModel?>> getSuperAdmins() async {
    final firestore = FirebaseFirestore.instance;

    final snapshot = await firestore
        .collection(userService.getCollectionName())
        .where('role', isEqualTo: UserRole.SuperAdmin.name)
        .get();

    if (snapshot.docs.isEmpty) return [];
    return snapshot.docs.map((doc) => UserModel.fromJson(doc.data())).toList();
  }

  @override
  Future<bool> isSuperUser(BuildContext context, WidgetRef ref) async {
    final currentUser = ref.read(userProviderState).user;
    if (currentUser == null) return false;
    if (currentUser.role != UserRole.SuperAdmin) return false;
    return true;
  }

  @override
  Future<void> signOut(WidgetRef ref) async {
    ref.read(userProviderState).setUser(null);
    await FirebaseAuth.instance.signOut();
  }

  @override
  Future<bool> isAdmin(BuildContext context, WidgetRef ref) async {
    final currentUser = ref.read(userProviderState).user;
    if (currentUser == null) return false;
    if (currentUser.role != UserRole.Admin) return false;
    return true;
  }

  @override
  Future<UserModel?> getCurrentUserByMail(String email, WidgetRef ref) async {
    final currentUser = ref.read(userProviderState).user;
    if (currentUser != null) return currentUser;
    final notifier = ref.read(userProviderState);
    final newCurrentUser = await userService.getByEmail(email);
    if (newCurrentUser != null) {
      notifier.setUser(newCurrentUser);
    }
    return newCurrentUser;
  }
}
