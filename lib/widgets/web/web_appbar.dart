import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/widgets/web/profile_menu_widget.dart';

class WebAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final String title;

  const WebAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;
    final currentUser = ref.watch(userProviderState).user;
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surface,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: theme.dividerColor.withValues(alpha: 0.6),
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            // LEFT
            Expanded(
              child: Row(
                children: [
                  Text(
                    'Pilotage',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),

                  const SizedBox(width: 10),

                  Flexible(
                    child: Text(
                      title,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // RIGHT
            _EstablishmentSelector(),

            const SizedBox(width: 12),

            IconButton(
              tooltip: 'Notifications',
              onPressed: () {
                // TODO notifications
              },
              icon: const Icon(Icons.notifications_none_rounded),
            ),

            const SizedBox(width: 8),

            if (user != null)
              ProfileMenuWidget(user: currentUser)
            else
              showConnectionBtn(context),
          ],
        ),
      ),
    );
  }

  Widget showConnectionBtn(BuildContext context) {
    return Row(
      children: [
        TextButton.icon(
          onPressed: () {
            context.push(RouteConstants.LOGIN_ROUTE);
          },
          icon: const Icon(Icons.login),
          label: Text(AppLocalizations.of(context)!.label_login_web),
        ),

        const SizedBox(width: 8),

        FilledButton.icon(
          onPressed: () {
            context.push(RouteConstants.REGISTER_ROUTE);
          },
          icon: const Icon(Icons.person_add_outlined),
          label: Text(AppLocalizations.of(context)!.label_registration),
        ),
      ],
    );
  }
}

class _EstablishmentSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedButton.icon(
      onPressed: () {
        // TODO: sélection établissement
      },
      icon: const Icon(Icons.storefront_outlined, size: 20),
      label: const Text('Tous les établissements'),
      style: OutlinedButton.styleFrom(
        foregroundColor: theme.colorScheme.onSurface,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        side: BorderSide(color: theme.dividerColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
