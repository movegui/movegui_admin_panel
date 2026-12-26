import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

class PressingConfigurationStatusBadge extends StatelessWidget {
  final bool isComplete;

  const PressingConfigurationStatusBadge({super.key, required this.isComplete});

  @override
  Widget build(BuildContext context) {
    final color = isComplete
        ? const Color(0xFF2E9B57)
        : const Color(0xFFE59A16);

    final backgroundColor = isComplete
        ? const Color(0xFFEAF5EE)
        : const Color(0xFFFFF4E5);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isComplete ? Icons.check_circle : Icons.warning_amber_rounded,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            isComplete
                ? AppLocalizations.of(context)!.complete
                : AppLocalizations.of(context)!.incomplete,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
