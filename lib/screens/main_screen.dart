import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movegui_admin_panel/exception/app_exception.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/services/authentification_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/widgets/app/app_appbar.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dash_board_side_menu.dart';
import 'package:movegui_admin_panel/widgets/app/widget_403.dart';
import 'package:movegui_admin_panel/widgets/web/web_appbar.dart';
import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/models/user/user_model.dart';
import '../responsive.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({
    super.key,
    required this.pageScreen,
    required this.title,
    required this.platformPermissions,
    required this.establishmentPermissions,
  });

  final Widget pageScreen;
  final String title;
  final Set<PlatformPermission> platformPermissions;
  final Set<EstablishmentPermission> establishmentPermissions;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => MainScreenState();
}

class MainScreenState extends ConsumerState<MainScreen> {
  UserModel? currentUser;
  late AuthentificationService authentificationService;
  bool isAuthorize = false;

  @override
  void initState() {
    try {
      authentificationService = getIt<AuthentificationService>();
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mounted) {
          if (AppLocalizations.of(context) != null) {
            final user = await authentificationService.getCurrentUser(
              context,
              ref,
            );
            final autorization = authentificationService.isAuthorize(
              user,
              widget.platformPermissions,
            );
            setState(() {
              currentUser = user;
              isAuthorize = autorization;
            });
          }
        }
      });
    } on NotDataFoundException catch (e) {
      throw NotDataFoundException(message: e.message);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Responsive.isDesktop(context)
          ? WebAppBar(title: widget.title)
          : AppAppbar(
              itemCount: ref.watch(shoppingProviderState).itemCount,
              title: widget.title,
            ),

      drawer: Responsive.isMobile(context)
          ? DashBoardSideMenu(
              platformPermissions: widget.platformPermissions,
              establishmentPermissions: widget.establishmentPermissions,
            )
          : null,

      body: (currentUser != null && isAuthorize)
          ? SafeArea(
              child: Responsive.isDesktop(context)
                  ? Row(
                      children: [
                        DashBoardSideMenu(
                          platformPermissions: widget.platformPermissions,
                          establishmentPermissions:
                              widget.establishmentPermissions,
                        ),
                        Expanded(child: widget.pageScreen),
                      ],
                    )
                  : widget.pageScreen,
            )
          : Widget403(),
    );
  }
}
