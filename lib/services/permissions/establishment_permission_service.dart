import 'package:movegui_admin_panel/extension/establishment_role_permissions.dart';
import 'package:movegui_admin_panel/services/api_service.dart';
import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_organization.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/enum/enum_establishment_role.dart';

import 'package:movegui_core/models/user/user_model.dart';
import 'package:movegui_core/models/establishment/establishment_members_model.dart';

class EstablishmentPermissionService {
  const EstablishmentPermissionService({required this.api});
  final ApiService api;

  bool canManageCustomServiceTypes({
    required UserModel user,
    required String storeId,
    EstablishmentMembersModel? membership,
  }) {
    final isMoveGuiAdmin =
        user.hasAccess(
          organization: Organization.Movegui_Admin,
          role: UserRole.SuperAdmin,
        ) ||
        user.hasAccess(
          organization: Organization.Movegui_Admin,
          role: UserRole.Admin,
        );

    if (isMoveGuiAdmin) {
      return true;
    }

    if (membership == null) {
      return false;
    }

    return membership.userId == user.id &&
        membership.storeId == storeId &&
        membership.isActive == true &&
        membership.roles.any(
          (role) =>
              role == EstablishmentRole.owner ||
              role == EstablishmentRole.manager,
        );
  }

  bool hasEstablishmentPermission({
    required EstablishmentMembersModel membership,
    required String userId,
    required String storeId,
    required EstablishmentPermission permission,
  }) {
    if (membership.isActive == false ||
        membership.userId != userId ||
        membership.storeId != storeId) {
      return false;
    }

    return membership.roles.any((role) => role.hasPermission(permission));
  }
}
