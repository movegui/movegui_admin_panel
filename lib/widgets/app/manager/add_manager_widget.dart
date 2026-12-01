import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/screens/auth/register_screen.dart';
import 'package:movegui_core/enum/enum_user_role.dart';

class AddManagerWidget extends ConsumerWidget {
  const AddManagerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: RegisterScreen(
        role: UserRole.Manager,
        title: AppLocalizations.of(context)!.register_employe_title,
      ),
    );
  }
}
