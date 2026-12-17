import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/recent_activity_view_model.dart';
import 'package:movegui_core/extension/activity_status_extension.dart';
import 'package:movegui_core/extension/actvity_type_extension.dart';

class RecentActivityWidget extends StatelessWidget {
  final RecentActivityViewModel activity;
  final ValueChanged<RecentActivityViewModel>? onActivityTap;

  const RecentActivityWidget({
    super.key,
    required this.activity,
    this.onActivityTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = activity.type.color;

    final date = activity.createdAt;
    final formattedDate =
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';

    return InkWell(
      onTap: () => onActivityTap?.call(activity),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 4,
          vertical: 12,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 1,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icône
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                activity.status.icon,
                color: activity.status.color,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            // Informations
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Première ligne : titre + catégorie
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          activity.viewModel.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF292929),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Badge compact
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          activity.type.name,
                          style: TextStyle(
                            color: color,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // Deuxième ligne : description + date
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          activity.reference.isNotEmpty
                              ? activity.reference
                              : 'Activité récente',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF858585),
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Text(
                        formattedDate,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF999999),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}






/*
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/recent_activity_view_model.dart';
import 'package:movegui_core/extension/activity_status_extension.dart';
import 'package:movegui_core/extension/actvity_type_extension.dart';

class RecentActivityWidget extends StatelessWidget {
  final RecentActivityViewModel activity;
  final ValueChanged<RecentActivityViewModel>? onActivityTap;

  const RecentActivityWidget({
    super.key,
    required this.activity,
    this.onActivityTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onActivityTap?.call(activity),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: activity.type.color.withValues(alpha: 0.20),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                activity.status.icon,
                color: activity.status.color,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),
            Expanded(
              child: Text(
                activity.viewModel.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF292929),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                [
                  if (activity.reference.isNotEmpty) activity.reference,
                  activity.viewModel.subtitle,
                ].join(' · '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: Color(0xFF858585)),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: activity.type.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  activity.type.name,
                  style: TextStyle(
                    color: activity.type.color,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Text(
                activity.createdAt.toIso8601String(),
                style: const TextStyle(fontSize: 10, color: Color(0xFF999999)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
*/