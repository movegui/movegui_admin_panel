import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';

class PressingServiceDetailsWidget extends StatelessWidget {
  final List<LaundryCatalogItemModel> services;
  const PressingServiceDetailsWidget(this.services, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.store_services_title,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: services.map((s) => Chip(label: Text(s.name))).toList(),
        ),
      ],
    );
  }
}
