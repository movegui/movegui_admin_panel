import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_establishment_role.dart';

extension EstablishmentRolePermissions on EstablishmentRole {
  Set<EstablishmentPermission> get permissions {
    switch (this) {
      case EstablishmentRole.owner:
        return {
          EstablishmentPermission.manageServices,
          EstablishmentPermission.manageOrders,
          EstablishmentPermission.manageEmployees,
          EstablishmentPermission.manageDeliveries,
          EstablishmentPermission.viewFinances,
          EstablishmentPermission.manageCustomServiceTypes,
        };

      case EstablishmentRole.manager:
        return {
          EstablishmentPermission.manageServices,
          EstablishmentPermission.manageOrders,
          EstablishmentPermission.manageDeliveries,
          EstablishmentPermission.viewFinances,
          EstablishmentPermission.manageCustomServiceTypes,
        };

      case EstablishmentRole.employe:
        return {EstablishmentPermission.manageOrders};

      case EstablishmentRole.driver:
        return {EstablishmentPermission.manageDeliveries};

      case EstablishmentRole.support:
        return {EstablishmentPermission.manageOrders};

      case EstablishmentRole.user:
        return {};
      case EstablishmentRole.guest:
        return {};
    }
  }

  bool hasPermission(EstablishmentPermission permission) {
    return permissions.contains(permission);
  }
}
