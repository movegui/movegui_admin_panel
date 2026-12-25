import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/providers/auth_provider.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_admin_panel/widgets/app/widget_403.dart';
import 'package:movegui_admin_panel/widgets/web/left_side_menu.dart';
import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/user/user_model.dart';

class DashBoardSideMenu extends ConsumerWidget {
  DashBoardSideMenu({
    super.key,
    required this.platformPermissions,
    required this.establishmentPermissions,
  });
  final Set<PlatformPermission> platformPermissions;
  final Set<EstablishmentPermission> establishmentPermissions;
  final userService = getIt<UserService>();

  void onPress(BuildContext context, WidgetRef ref, String routeName) {
    context.go(routeName);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(userProviderState).user;
    final themeState = ref.read(themeProvider);

    if (currentUser == null) {
      userService.logout(ref);
      context.go(RouteConstants.LOGIN_ROUTE);
    }

    final authorized = userService.isAuthorize(
      currentUser,
      platformPermissions,
    );

    if (authorized && currentUser != null) {
      final menu = LeftSideMenu(
        role: currentUser.role,
        onNavigate: (route) {
          if (route.startsWith('/')) context.go(route);
        },
        onLogout: () {
          // ref.read(authRoles.notifier).logout();
          FirebaseAuth.instance.signOut();
          context.go(RouteConstants.LOGIN_ROUTE);
        },
        onThemeChanged: (value) {
          themeState.setDarkTheme(themeValue: value);
        },
      );

      if (Responsive.isDesktop(context)) return menu;

      return Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        child: menu,
      );
    }

    return Widget403();

    /*
    final authState = ref.watch(authRoles);
    final themeState = ref.read(themeProvider);

    return FutureBuilder<UserModel?>(
      future: userService.getCurrentUser(
        context,
        ref,
      ), // loadCurrentUser(context, ref),
      builder: (context, userSnapshot) {
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userSnapshot.hasError) {
          return Text(
            userSnapshot.error.toString(),
            style: TextStyle(color: AppColors.error),
          );
        }

        final currentUser = userSnapshot.data;

        

        return authState.when(
          data: (user) {
            if (user == null) {
              return Text(
                AppLocalizations.of(context)!.error_authorization,
                style: TextStyle(color: AppColors.error),
              );
            }

            if (currentUser == null ||
                user.uid != currentUser.id ||
                user.role != currentUser.role.name) {
              return Text(
                AppLocalizations.of(context)!.error_authorization,
                style: TextStyle(color: AppColors.error),
              );
            }

            
            final allowedRoles = {
              UserRole.Employe.name,
              UserRole.Admin.name,
              UserRole.SuperAdmin.name,
            };

            if (!allowedRoles.contains(user.role)) {
              return Text(
                AppLocalizations.of(context)!.error_authorization,
                style: TextStyle(color: AppColors.error),
              );
            }


            final menu = MoveGuiDrawer(
              role: currentUser.role,
              onNavigate: (route) {
                if (route.startsWith('/')) context.go(route);
              },
              onLogout: () {
                // ref.read(authRoles.notifier).logout();
                FirebaseAuth.instance.signOut();
                context.go(RouteConstants.LOGIN_ROUTE);
              },
              onThemeChanged: (value) {
                themeState.setDarkTheme(themeValue: value);
              },
            );

            if (Responsive.isDesktop(context)) return menu;

            return Drawer(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              child: menu,
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text(e.toString()),
        );
      },
    );
    */
  }

  bool isSuperAdmin(UserModel currentUser, AppUser user) {
    return currentUser.role == UserRole.SuperAdmin &&
        user.role == UserRole.SuperAdmin.name;
  }

  bool isAdmin(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
        }.contains(user.role) &&
        {UserRole.Admin, UserRole.SuperAdmin}.contains(currentUser.role);
  }

  bool isManager(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
        }.contains(user.role) &&
        {UserRole.Admin, UserRole.SuperAdmin}.contains(currentUser.role);
  }

  bool isEmployee(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
          UserRole.Employe.name,
        }.contains(user.role) &&
        {
          UserRole.Admin,
          UserRole.SuperAdmin,
          UserRole.Employe,
        }.contains(currentUser.role);
  }

  bool isDriver(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
          UserRole.Employe.name,
        }.contains(user.role) &&
        {
          UserRole.Admin,
          UserRole.SuperAdmin,
          UserRole.Employe,
        }.contains(currentUser.role);
  }
}
