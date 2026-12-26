import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_core/models/adress_model.dart';

extension AdressTypeLocalization on AdressType {
  String localizationName(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (this) {
      AdressType.home => l10n.address_home_title,
      AdressType.office => l10n.address_office_title,
      AdressType.neighbor => l10n.address_neighbor_title,
      AdressType.other => l10n.address_other_title,
    };
  }
}
