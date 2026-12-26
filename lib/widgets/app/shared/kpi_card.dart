import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/viewmodels/kpi_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/icon_badge_widget.dart';
import 'package:movegui_admin_panel/widgets/util/section_container_widget.dart';
import 'package:movegui_core/extension/kpi_type_extension.dart';

class KpiCard extends StatelessWidget {
  final KpiViewModel item;
  final double? progress;

  const KpiCard({super.key, required this.item, required this.progress});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final trendColor = (progress ?? 0.0) > 0.0
        ? AppColors.active
        : progress == 0.0
        ? AppColors.disabled
        : AppColors.error;

    final subtitle = item.viewModel.subtitle?.trim() ?? '';
    final hasTrend = subtitle.isNotEmpty;

    return SectionContainerWidget(
      padding: 12,
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    item.viewModel.title.isEmpty
                        ? item.viewModel.model.name
                        : item.viewModel.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),

                const SizedBox(width: WidgetConstants.sepWidget),

                IconBadgeWidget(
                  icon: item.kpi.icon,
                  color: item.kpi.color,
                  surface: 32,
                ),
              ],
            ),

            const SizedBox(height: WidgetConstants.sepWidget),

            // Valeur principale
            Text(
              item.viewModel.value ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: const Color(0xFF172554),
              ),
            ),

            const SizedBox(height: WidgetConstants.sepWidget),

            // Badge d'évolution
            if (hasTrend)
              Row(
                children: [
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: trendColor.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            (progress ?? 0.0) > 0.0
                                ? Icons.trending_up_rounded
                                : progress == 0.0
                                ? Icons.trending_flat_rounded
                                : Icons.trending_down_rounded,
                            size: 16,
                            color: trendColor,
                          ),

                          const SizedBox(width: WidgetConstants.sepWidget),

                          Flexible(
                            child: Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: trendColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
