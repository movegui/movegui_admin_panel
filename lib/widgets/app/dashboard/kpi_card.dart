import 'package:material_ui/material_ui.dart';

import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/util/icon_badge_widget.dart';
import 'package:movegui_admin_panel/widgets/util/section_container_widget.dart';

class KpiCard extends StatelessWidget {
  final ModuleItemViewModel item;
  final bool? positive;

  const KpiCard({super.key, required this.item, this.positive = true});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final iconColor = item.color ?? colorScheme.primary;

    final trendColor = positive == true ? AppColors.active : AppColors.error;

    final subtitle = item.subtitle?.trim() ?? '';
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
                    item.title.isEmpty ? item.model.name : item.title,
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
                  icon: item.icon ?? Icons.abc,
                  color: iconColor,
                  surface: 32,
                ),
              ],
            ),

            const SizedBox(height: WidgetConstants.sepWidget),

            // Valeur principale
            Text(
              item.value ?? '',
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
                            positive == true
                                ? Icons.trending_up_rounded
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

/*
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/widgets/util/icon_badge_widget.dart';
import 'package:movegui_admin_panel/widgets/util/section_container_widget.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';

class KpiCard extends StatelessWidget {
  final ModuleItemViewModel item;
  final bool? positive;

  const KpiCard({super.key, required this.item, this.positive = true});

  @override
  Widget build(BuildContext context) {
    final iconColor = item.color ?? Theme.of(context).primaryColor;
    final trendColor = positive == true ? AppColors.active : AppColors.error;

    return SectionContainerWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconBadgeWidget(icon: item.icon ?? Icons.abc, color: iconColor),

          const SizedBox(width: WidgetConstants.sepWidget),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title.isEmpty ? item.model.name : item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF572126),
                            ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      positive == true
                          ? Icons.trending_up_rounded
                          : Icons.trending_down_rounded,
                      size: 20,
                      color: trendColor,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.value ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF172554),
                  ),
                ),

                if (item.subtitle != null && item.subtitle!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: trendColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/
