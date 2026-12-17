   import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

String shortOrderId(String orderId) {
    final id = orderId.length > 8
        ? orderId.substring(0, 8)
        : orderId;

    return '#${id.toUpperCase()}';
  }

    final NumberFormat currencyFormat = NumberFormat.currency(
    locale: 'fr_Fr',
    symbol: 'Gnf',
    decimalDigits: 2,
  );

   String  getDay(int day, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

   return switch(day){
    0 => l10n.day_monday,
    1 => l10n.day_tuessday,
    2 => l10n.day_wednesday,
    4 => l10n.day_thursday,
    5 => l10n.day_friday,
    6 => l10n.day_saturday,
    7 => l10n.day_sunday,
    _ => ''

   };

  }
