import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movegui_admin_panel/consts/theme_provider.dart';
import 'package:movegui_admin_panel/providers/appbar_title_provider.dart';
import 'package:movegui_admin_panel/providers/shopping_provider.dart';
import 'package:movegui_admin_panel/providers/establishment_provider.dart';
import 'package:movegui_admin_panel/providers/user_provider.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_core/providers/address_provider.dart';
import 'package:movegui_core/providers/localisation_provider.dart';
import 'package:movegui_core/services/location_service.dart';

final shoppingProviderState = ChangeNotifierProvider<ShoppingProvider>((ref) {
  return ShoppingProvider();
});

final storeProviderState = ChangeNotifierProvider<EstablishmentProvider>((ref) {
  return EstablishmentProvider();
});

final userProviderState = ChangeNotifierProvider<UserProvider>((ref) {
  return UserProvider();
});

final appbarTitleProviderState = ChangeNotifierProvider<AppbarTitleProvider>((
  ref,
) {
  return AppbarTitleProvider();
});

final addressProviderState = ChangeNotifierProvider<AddressProvider>((ref) {
  return AddressProvider();
});

final themeProvider = ChangeNotifierProvider<ThemeProvider>(
  (ref) => ThemeProvider(),
);

/*
final previousRouteProviderState = ChangeNotifierProvider<PreviousRouteProvider>((ref) {
  return PreviousRouteProvider();
});
*/

final locationProviderState = ChangeNotifierProvider<LocalisationProvider>((
  ref,
) {
  return LocalisationProvider(getIt<LocationService>());
});

final currentAddressProvider = FutureProvider<AddressProvider>((ref) async {
  return AddressProvider();
});

// previousRouteProvider
