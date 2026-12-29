import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_core/consts/app_colors.dart';

class StatusToggleWidget extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;
  final String? activeDescription;
  final String? deactiveDescription;

  const StatusToggleWidget({
    super.key,
    required this.isActive,
    required this.onChanged,
    this.activeDescription,
    this.deactiveDescription,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final localizations = AppLocalizations.of(context)!;

    final statusColor = isActive ? AppColors.active : AppColors.disabled;

    final title = isActive
        ? localizations.service_active_title
        : deactiveDescription ?? localizations.service_deactive_title;

    final description = isActive
        ? activeDescription ?? localizations.service_active_descrip
        : localizations.service_deactive_descrip;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        children: [
          // Icône du statut
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              isActive
                  ? Icons.check_circle_outline
                  : Icons.highlight_off_outlined,
              color: statusColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isActive
                        ? colorScheme.onSurface
                        : AppColors.disabled,
                  ),
                ),

                const SizedBox(height: 4),
                Responsive.isDesktop(context)
                    ? Text(
                        description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isActive
                              ? colorScheme.onSurfaceVariant
                              : AppColors.disabled,
                          height: 1.4,
                        ),
                      )
                    : Text(''),
              ],
            ),
          ),

          const SizedBox(width: 12),

          Switch(
            value: isActive,
            onChanged: onChanged,
            activeThumbColor: colorScheme.primary,
            activeTrackColor: colorScheme.primary.withValues(alpha: 0.35),
            inactiveThumbColor: AppColors.disabled,
          ),
        ],
      ),
    );
  }
}
