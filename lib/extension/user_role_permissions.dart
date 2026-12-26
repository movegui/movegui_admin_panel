import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/enum/enum_user_role.dart';

extension UserRolePermissions on UserRole {
  Set<PlatformPermission> get permissions {
    switch (this) {
      case UserRole.SuperAdmin:
        return PlatformPermission.values.toSet();

      case UserRole.Admin:
        return {
          PlatformPermission.viewUsers,
          PlatformPermission.createUser,
          PlatformPermission.updateUser,
          PlatformPermission.deactivateUser,

          PlatformPermission.viewEstablishments,
          PlatformPermission.createEstablishment,
          PlatformPermission.updateEstablishment,
          PlatformPermission.activateEstablishment,
          PlatformPermission.deactivateEstablishment,

          PlatformPermission.viewGlobalServiceTypes,
          PlatformPermission.createGlobalServiceType,
          PlatformPermission.updateGlobalServiceType,
          PlatformPermission.deleteGlobalServiceType,

          PlatformPermission.viewEstablishmentServices,
          PlatformPermission.manageEstablishmentServices,

          PlatformPermission.viewPlatformEmployees,
          PlatformPermission.managePlatformEmployees,

          PlatformPermission.viewPlatformAdmins,

          PlatformPermission.viewPlatformDrivers,
          PlatformPermission.managePlatformDrivers,

          PlatformPermission.viewOrders,
          PlatformPermission.updateOrder,
          PlatformPermission.cancelOrder,

          PlatformPermission.viewPayments,
          PlatformPermission.refundPayment,

          // CUSTOMERS
          PlatformPermission.viewCustomers,
          PlatformPermission.updateCustomer,

          // REPORTS
          PlatformPermission.viewReports,
          PlatformPermission.exportReports,

          // SETTINGS
          PlatformPermission.viewPlatformSettings,
          PlatformPermission.managePlatformSettings,

          // SECURITY
          PlatformPermission.viewAuditLogs,
          PlatformPermission.managePlatformPermissions,

          PlatformPermission.viewPlatformDashboard,
        };

      case UserRole.Employe:
        return {
          PlatformPermission.viewUsers,
          PlatformPermission.createUser,
          PlatformPermission.updateUser,

          PlatformPermission.viewEstablishments,
          PlatformPermission.updateEstablishment,
          PlatformPermission.activateEstablishment,

          PlatformPermission.viewGlobalServiceTypes,
          PlatformPermission.updateGlobalServiceType,

          PlatformPermission.viewEstablishmentServices,
          PlatformPermission.manageEstablishmentServices,

          PlatformPermission.viewOrders,
          PlatformPermission.updateOrder,
          PlatformPermission.cancelOrder,

          PlatformPermission.viewCustomers,
          PlatformPermission.updateCustomer,

          PlatformPermission.viewPlatformDashboard,
        };

      case UserRole.Support:
        return {
          PlatformPermission.viewPlatformDashboard,
          PlatformPermission.managePlatformDrivers,

          PlatformPermission.managePlatformPermissions,

          PlatformPermission.viewPlatformSettings,
          PlatformPermission.managePlatformSettings,

          PlatformPermission.viewEstablishmentServices,
          PlatformPermission.manageEstablishmentServices,

          PlatformPermission.viewPlatformEmployees,
          PlatformPermission.managePlatformEmployees,

          PlatformPermission.viewUsers,
          PlatformPermission.createUser,
          PlatformPermission.updateUser,

          PlatformPermission.viewGlobalServiceTypes,
          PlatformPermission.updateGlobalServiceType,

          PlatformPermission.viewEstablishments,
          PlatformPermission.updateEstablishment,
        };

      default:
        return {};
    }
  }

  bool hasPermission(Set<PlatformPermission> permissions) {
    return permissions.containsAll(permissions);
  }
}
