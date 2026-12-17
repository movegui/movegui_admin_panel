import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';

extension EstablishmentTypeLocalization on EstablishmentType {

  String  localizationName(BuildContext context)  {
    final l10n = AppLocalizations.of(context)!;
 
  return switch(this) {

    EstablishmentType.laundry => l10n.module_pressing_name,
    EstablishmentType.pastry => l10n.module_pastry_name,
    EstablishmentType.supplier => l10n.module_supplier_name,
    EstablishmentType.professional => l10n.module_professional_name,
    EstablishmentType.superMarket => l10n.module_super_market_name,
    EstablishmentType.pharmacy => l10n.module_pharmacy_name,
    EstablishmentType.restaurant => l10n.module_restaurant_name,
    EstablishmentType.other => l10n.module_other_name,
  };
  }

}