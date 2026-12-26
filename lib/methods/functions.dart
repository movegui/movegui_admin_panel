import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

String shortOrderId(String orderId) {
  final id = orderId.length > 8 ? orderId.substring(0, 8) : orderId;

  return '#${id.toUpperCase()}';
}

final NumberFormat currencyFormat = NumberFormat.currency(
  locale: 'fr_Fr',
  symbol: 'Gnf',
  decimalDigits: 2,
);

String getDay(int day, BuildContext context) {
  final l10n = AppLocalizations.of(context)!;

  return switch (day) {
    0 => l10n.day_monday,
    1 => l10n.day_tuessday,
    2 => l10n.day_wednesday,
    4 => l10n.day_thursday,
    5 => l10n.day_friday,
    6 => l10n.day_saturday,
    7 => l10n.day_sunday,
    _ => '',
  };
}

String? toCommuneName(String? minucipality) {
  if (minucipality == null) return null;

  const labels = {
    'di': COMMUNE_DIXINN,
    'gb': COMMUNE_GBESSIA,
    'ka': COMMUNE_KALOUM,
    'kg': COMMUNE_KAGBELEN,
    'ks': COMMUNE_KASSA,
    'la': COMMUNE_LAMBANYI,
    'ma': COMMUNE_MATAM,
    'mn': COMMUNE_MANEAH,
    'mt': COMMUNE_MATOTO,
    'ra': COMMUNE_RATOMA,
    'so': COMMUNE_SONFONIA,
    'sn': COMMUNE_SANOYAH,
    'to': COMMUNE_TOMBOLIA,
  };

  // if (!labels.containsKey(minucipality)) return minucipality;

  for (final entry in labels.entries) {
    if (entry.key == minucipality) return entry.value;
  }

  return minucipality;
}
