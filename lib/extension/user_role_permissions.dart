import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/enum/enum_user_role.dart';

extension UserRolePermissions on UserRole {
  Set<PlatformPermission> get permissions {
    switch (this) {
      case UserRole.SuperAdmin:
        return PlatformPermission.values.toSet();

      case UserRole.Admin:
        return {
          PlatformPermission.manageUsers,
          PlatformPermission.manageEstablishments,
          PlatformPermission.manageGlobalServiceTypes,
          PlatformPermission.managePlatformEmployees,
          PlatformPermission.managePlatformDrivers,
          PlatformPermission.viewPlatformDashboard,
          PlatformPermission.managePlatformSettings,
        };

      case UserRole.Employe:
        return {
          PlatformPermission.viewPlatformDashboard,
          PlatformPermission.manageGlobalServiceTypes,
          PlatformPermission.manageEstablishments,
          PlatformPermission.managePlatformDrivers,
        };

      case UserRole.Support:
        return {
          PlatformPermission.viewPlatformDashboard,
          PlatformPermission.manageEstablishments,
          PlatformPermission.managePlatformDrivers,
        };

      default:
        return {};
    }
  }

  bool hasPermission(Set<PlatformPermission> permissions) {
    return permissions.containsAll(permissions);
  }
}
