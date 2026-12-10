import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/app/shared/button/dashboard_header_button.dart';

class DashboardHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? buttonText;
  final VoidCallback onPressed;
  final List<Widget>? actions;

  const DashboardHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    this.buttonText,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: WidgetConstants.sepWidget,
        vertical: 12,
      ),
      child: Responsive.isDesktop(context)
          ? _buidDesktop(context)
          : _buildMobile(context),
    );
  }

  Widget _buidDesktop(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (Navigator.of(context).canPop()) ...[
          IconButton(
            tooltip: AppLocalizations.of(context)!.btn_back,
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back_rounded, size: 20),
          ),
          const SizedBox(width: 12),
        ],

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),

        if (actions != null && actions!.isNotEmpty) ...[
          ...actions!,
          const SizedBox(width: 12),
        ],
        DashboardHeaderButton(
          label: buttonText ?? AppLocalizations.of(context)!.btn_create,
          icon: Icons.add,
          onPressed: onPressed,
          width: 130,
        ),
      ],
    );
  }

  Widget _buildMobile(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (Navigator.of(context).canPop()) ...[
              IconButton(
                tooltip: AppLocalizations.of(context)!.btn_back,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.arrow_back_rounded, size: 20),
              ),
              const SizedBox(width: 8),
            ],

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Align(
          alignment: Alignment.centerRight,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ...?actions,
              DashboardHeaderButton(
                label: buttonText ?? AppLocalizations.of(context)!.btn_create,
                icon: Icons.add,
                onPressed: onPressed,
                width: 90,
                height: 38,
                fontsize: 14,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
