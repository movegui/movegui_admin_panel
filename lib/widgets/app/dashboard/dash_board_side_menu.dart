import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_admin_panel/widgets/app/widget_403.dart';
import 'package:movegui_admin_panel/widgets/web/left_side_menu.dart';
import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';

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
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!context.mounted) return;

        await userService.logout(ref);

        if (!context.mounted) return;

        context.go(RouteConstants.LOGIN_ROUTE);
      });
    }

    if (currentUser != null) {
      final menu = LeftSideMenu(
        role: currentUser.role,
        onNavigate: (route) {
          if (route.startsWith('/')) context.go(route);
        },
        onLogout: () {
          FirebaseAuth.instance.signOut();
          context.go(RouteConstants.LOGIN_ROUTE);
        },
        onThemeChanged: (value) {
          themeState.setDarkTheme(themeValue: value);
        },
      );

      return Drawer(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        child: menu,
      );
    }

    return Widget403();
  }
}
