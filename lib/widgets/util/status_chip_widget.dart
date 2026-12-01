import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

class StatusChip extends StatelessWidget {
  final bool active;
  final double? fontsize;

  const StatusChip({super.key, required this.active, this.fontsize});

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.active : AppColors.disabled;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active
            ? '●  ${AppLocalizations.of(context)!.status_actif}'
            : '●  ${AppLocalizations.of(context)!.status_inactif}',
        style: TextStyle(
          color: color,
          fontSize: fontsize ?? 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
