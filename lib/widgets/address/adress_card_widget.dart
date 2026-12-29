import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/adress_view_model.dart';
import 'package:movegui_core/widget/util/icon_badge_widget.dart';

class AdressCardWidget extends StatelessWidget {
  const AdressCardWidget({
    super.key,
    required this.viewModel,
    required this.onEdit,
    required this.onDelete,
  });
  final AdressViewModel viewModel;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Theme.of(context).primaryColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconBadgeWidget(icon: Icons.location_on_outlined),

          /*
          // Location icon
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: softBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.location_on_outlined,
              color: primaryColor,
              size: 28,
            ),
          ),
          */
          const SizedBox(width: 20),

          // Address details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      viewModel.type.name,
                      style: Theme.of(context).textTheme.displayMedium!
                          .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    if (viewModel.isDefault)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Par défaut',
                          style: Theme.of(context).textTheme.displaySmall!
                              .copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                          /*
                          TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: primaryColor,
                          ),
                          */
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 6),

                Text(
                  viewModel.title,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                /* 
                  const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: primaryColor,
                  ),
                  */
                //   ),
                const SizedBox(height: 6),

                Text(
                  '${AppLocalizations.of(context)!.label_district} : ${viewModel.district}  ·  '
                  '${AppLocalizations.of(context)!.label_municipality} : ${viewModel.mucipality}',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Actions
          Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () => onEdit,
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: const Text('Modifier'),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
              ),

              TextButton.icon(
                onPressed: () => onDelete,
                icon: const Icon(Icons.delete_outline, size: 18),
                label: const Text('Supprimer'),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
