import 'package:flutter/material.dart';
import 'package:movegui_admin_panel/consts/constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';


import '../services/assets_manager.dart';

class AppConstants {
  static const name = "MoveGui";
  static const Adresse = "Ratoma";
  static const MAX_ADRESSES = 5;

  static const String imageUrl = 'https://i.ibb.co/JM0KMG0/riz-gras.jpg';
  //  'https://i.ibb.co/8r1Ny2n/20-Nike-Air-Force-1-07.png';

  static List<String> bannersImages = [
    AssetsManager.banner1,
    AssetsManager.banner2,
  ];

  // [url=https://ibb.co/JM0KMG0][img]https://i.ibb.co/JM0KMG0/riz-gras.jpg[/img][/url]

  static Future<List<String>> daysOfWeek(BuildContext context) async {
    return [
      AppLocalizations.of(context)!.day_lundi,
      AppLocalizations.of(context)!.day_mardi,
      AppLocalizations.of(context)!.day_mercredi,
      AppLocalizations.of(context)!.day_jeudi,
      AppLocalizations.of(context)!.day_vendredi,
      AppLocalizations.of(context)!.day_samedi,
      AppLocalizations.of(context)!.day_dimanche,
    ];
  }

  static Future<List<LaundryServiceTypeModel>> getPressingServices(
    BuildContext context,
  ) {
    return getPressingServicesTypes(context);
  }

  static Future<List<LaundryServiceTypeModel>> getPressingServicesTypes(
    BuildContext context, {
    AppLocalizations? localizations,
  }
  ) async {
    final strings = localizations ?? AppLocalizations.of(context)!;
    return [
      LaundryServiceTypeModel(
        id: '001',
        name: strings.pressing_service_delicate_fabrics,
        description: strings.pressing_service_delicate_fabrics_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'dry_cleaning',
        colorValue: 'purple',
        */
      ),

      LaundryServiceTypeModel(
        id: '002',
        name: strings.pressing_service_folding,
        description: strings.pressing_service_folding_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'inventory_2',
        colorValue: 'indigo',
        */
      ),

      LaundryServiceTypeModel(
        id: '003',
        name: strings.pressing_service_dry_cleaning,
        description: strings.pressing_service_dry_cleaning_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'local_laundry_service',
        colorValue: 'teal',
        */
      ),

      LaundryServiceTypeModel(
        id: '004',
        name: strings.pressing_service_home_laundry,
        description: strings.pressing_service_home_laundry_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'home',
        colorValue: 'deepPurple',
        */
      ),

      LaundryServiceTypeModel(
        id: '005',
        name: strings.pressing_service_ironing,
        description: strings.pressing_service_ironing_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'iron',
        colorValue: 'orange',
        */
      ),

      LaundryServiceTypeModel(
        id: '006',
        name: strings.pressing_service_laundry,
        description: strings.pressing_service_laundry_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'local_laundry_service',
        colorValue: 'blue',
        */
      ),

      LaundryServiceTypeModel(
        id: '007',
        name: strings.pressing_service_service_express,
        description: strings.pressing_service_service_express_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'bolt',
        colorValue: 'amber',
        */
      ),

      LaundryServiceTypeModel(
        id: '008',
        name: strings.pressing_service_stain_removal,
        description: strings.pressing_service_stain_removal_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'cleaning_services',
        colorValue: 'red',
        */
      ),

      LaundryServiceTypeModel(
        id: '009',
        name: strings.pressing_service_washing,
        description: strings.pressing_service_washing_descrip,
        pricingType: PricingType.fixed,
        createdAt: DateTime.now(),
        isActive: true,
        /*
        iconName: 'water_drop',
        colorValue: 'cyan',
        */
      ),
    ];
  }

  static String getMunicipality(String value) {
    switch (value) {
      case 'di':
        return COMMUNE_DIXINN;
      case 'gb':
        return COMMUNE_GBESSIA;
      case 'ka':
        return COMMUNE_KALOUM;
      case 'kg':
        return COMMUNE_KAGBELEN;
      case 'ks':
        return COMMUNE_KASSA;
      case 'la':
        return COMMUNE_LAMBANYI;
      case 'ma':
        return COMMUNE_MATAM;
      case 'mn':
        return COMMUNE_MANEAH;
      case 'mt':
        return COMMUNE_MATOTO;
      case 'ra':
        return COMMUNE_RATOMA;
      case 'so':
        return COMMUNE_SONFONIA;
      case 'sn':
        return COMMUNE_SANOYAH;
      case 'to':
        return COMMUNE_TOMBOLIA;
      default:
        return '';
    }
  }

  static String getGender(String value, BuildContext context) {
    switch (value) {
      case 'm':
        return AppLocalizations.of(context)!.gender_masculin;
      case 'f':
        return AppLocalizations.of(context)!.gender_female;
      default:
        return '';
    }
  }
}

abstract class StoreConstants extends ImageConstatnt {
  String getNameLabelText(BuildContext context);
  String getNameHinterText(BuildContext context);
  String getDescripLabelText(BuildContext context);
  String getDescripHinterText(BuildContext context);
  String getAdressLabeltext(BuildContext context);
  String getAdressHinterText(BuildContext context);
  String getEmailLabelText(BuildContext context);
  String getEmailHinterText(BuildContext context);
  String getPhoneLabelText(BuildContext context);
  String getPhoneHinterText(BuildContext context);
  String getSaveSuccessText(BuildContext context);
  String getTypeStoreText(BuildContext context);
  String getMenuTitleText(BuildContext context);
  String getStoreCategory(BuildContext context);
  String getCollectionName();
}

class ImageConstatnt {
  String getImageSelectionErrorText() {
    return 'Veuillez choisir une Image svp !!';
  }

  String getImageSelectionText() {
    return 'Une Erreur s\'est produite';
  }
}

class RestaurantConstants extends StoreConstants {
  @override
  String getAdressHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_adress_hinter_text(getStoreCategory(context));
  }

  @override
  String getAdressLabeltext(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress;
  }

  @override
  String getDescripHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_description_hinter_text(getStoreCategory(context));
  }

  @override
  String getDescripLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.description_title;
  }

  @override
  String getEmailHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_email_hinter_text(getStoreCategory(context));
  }

  @override
  String getEmailLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress_email;
  }

  @override
  String getNameHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_name_hinter_text(getStoreCategory(context));
  }

  @override
  String getNameLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.module_restaurant_name;
  }

  @override
  String getPhoneHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_phone_hinter_text(getStoreCategory(context));
  }

  @override
  String getPhoneLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.label_phone;
  }

  @override
  String getSaveSuccessText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_add_success_message(getStoreCategory(context));
  }

  @override
  String getTypeStoreText(BuildContext context) {
    return AppLocalizations.of(context)!.store_type(getStoreCategory(context));
  }

  @override
  String getMenuTitleText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_bar_title(getStoreCategory(context));
  }

  @override
  String getStoreCategory(BuildContext context) {
    return AppLocalizations.of(context)!.module_restaurant_name;
  }

  @override
  String getCollectionName() {
    return "restaurants_model";
  }
}

class ProfessionConstants extends StoreConstants {
  @override
  String getAdressHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_adress_hinter_text(getStoreCategory(context));
  }

  @override
  String getAdressLabeltext(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress;
  }

  @override
  String getDescripHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_description_hinter_text(getStoreCategory(context));
  }

  @override
  String getDescripLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.description_title;
  }

  @override
  String getEmailHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_email_hinter_text(getStoreCategory(context));
  }

  @override
  String getEmailLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress_email;
  }

  @override
  String getNameHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_name_hinter_text(getStoreCategory(context));
  }

  @override
  String getNameLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.module_profession_name;
  }

  @override
  String getPhoneHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_phone_hinter_text(getStoreCategory(context));
  }

  @override
  String getPhoneLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.label_phone;
  }

  @override
  String getSaveSuccessText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_add_success_message(getStoreCategory(context));
  }

  @override
  String getTypeStoreText(BuildContext context) {
    return AppLocalizations.of(context)!.store_type(getStoreCategory(context));
  }

  @override
  String getMenuTitleText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_bar_title(getStoreCategory(context));
  }

  @override
  String getStoreCategory(BuildContext context) {
    return AppLocalizations.of(context)!.module_profession_name;
  }

  @override
  String getCollectionName() {
    return "professionnels_model";
  }
}

class PatisserieConstants extends StoreConstants {
  @override
  String getAdressHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_adress_hinter_text(getStoreCategory(context));
  }

  @override
  String getAdressLabeltext(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress;
  }

  @override
  String getDescripHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_description_hinter_text(getStoreCategory(context));
  }

  @override
  String getDescripLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.description_title;
  }

  @override
  String getEmailHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_email_hinter_text(getStoreCategory(context));
  }

  @override
  String getEmailLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress_email;
  }

  @override
  String getNameHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_name_hinter_text(getStoreCategory(context));
  }

  @override
  String getNameLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.module_pastry_name;
  }

  @override
  String getPhoneHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_phone_hinter_text(getStoreCategory(context));
  }

  @override
  String getPhoneLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.label_phone;
  }

  @override
  String getSaveSuccessText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_add_success_message(getStoreCategory(context));
  }

  @override
  String getTypeStoreText(BuildContext context) {
    return AppLocalizations.of(context)!.store_type(getStoreCategory(context));
  }

  @override
  String getMenuTitleText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_bar_title(getStoreCategory(context));
  }

  @override
  String getStoreCategory(BuildContext context) {
    return AppLocalizations.of(context)!.module_pastry_name;
  }

  @override
  String getCollectionName() {
    return "patisseries_model";
  }
}

class PressingConstants extends StoreConstants {
  @override
  String getAdressHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_adress_hinter_text(getStoreCategory(context));
  }

  @override
  String getAdressLabeltext(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress;
  }

  @override
  String getDescripHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_description_hinter_text(getStoreCategory(context));
  }

  @override
  String getDescripLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_description_pressing;
  }

  @override
  String getEmailHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_email_hinter_text(getStoreCategory(context));
  }

  @override
  String getEmailLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress_email;
  }

  @override
  String getNameHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_name_hinter_text(getStoreCategory(context));
  }

  @override
  String getNameLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_pressing_name;
  }

  @override
  String getPhoneHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_phone_hinter_text(getStoreCategory(context));
  }

  @override
  String getPhoneLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.label_phone;
  }

  @override
  String getSaveSuccessText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_add_success_message(getStoreCategory(context));
  }

  @override
  String getTypeStoreText(BuildContext context) {
    return AppLocalizations.of(context)!.store_type(getStoreCategory(context));
  }

  @override
  String getMenuTitleText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_bar_title(getStoreCategory(context));
  }

  @override
  String getStoreCategory(BuildContext context) {
    return AppLocalizations.of(context)!.module_pressing_name;
  }

  @override
  String getCollectionName() {
    return "pressings_model";
  }
}

class SuperMarktConstants extends StoreConstants {
  @override
  String getAdressHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_adress_hinter_text(getStoreCategory(context));
  }

  @override
  String getAdressLabeltext(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress;
  }

  @override
  String getDescripHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_description_hinter_text(getStoreCategory(context));
  }

  @override
  String getDescripLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.description_title;
  }

  @override
  String getEmailHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_email_hinter_text(getStoreCategory(context));
  }

  @override
  String getEmailLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress_email;
  }

  @override
  String getNameHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_name_hinter_text(getStoreCategory(context));
  }

  @override
  String getNameLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.module_super_market_name;
  }

  @override
  String getPhoneHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_phone_hinter_text(getStoreCategory(context));
  }

  @override
  String getPhoneLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.label_phone;
  }

  @override
  String getSaveSuccessText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_add_success_message(getStoreCategory(context));
  }

  @override
  String getTypeStoreText(BuildContext context) {
    return AppLocalizations.of(context)!.store_type(getStoreCategory(context));
  }

  @override
  String getMenuTitleText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_bar_title(getStoreCategory(context));
  }

  @override
  String getStoreCategory(BuildContext context) {
    return AppLocalizations.of(context)!.module_super_market_name;
  }

  @override
  String getCollectionName() {
    return "superMarkts_model";
  }
}

class SupplierConstants extends StoreConstants {
  @override
  String getAdressHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_adress_hinter_text(getStoreCategory(context));
  }

  @override
  String getAdressLabeltext(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress;
  }

  @override
  String getDescripHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_description_hinter_text(getStoreCategory(context));
  }

  @override
  String getDescripLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.description_title;
  }

  @override
  String getEmailHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_email_hinter_text(getStoreCategory(context));
  }

  @override
  String getEmailLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.input_hint_adress_email;
  }

  @override
  String getNameHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_name_hinter_text(getStoreCategory(context));
  }

  @override
  String getNameLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.module_supplier_name;
  }

  @override
  String getPhoneHinterText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_phone_hinter_text(getStoreCategory(context));
  }

  @override
  String getPhoneLabelText(BuildContext context) {
    return AppLocalizations.of(context)!.label_phone;
  }

  @override
  String getSaveSuccessText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_add_success_message(getStoreCategory(context));
  }

  @override
  String getTypeStoreText(BuildContext context) {
    return AppLocalizations.of(context)!.store_type(getStoreCategory(context));
  }

  @override
  String getMenuTitleText(BuildContext context) {
    return AppLocalizations.of(
      context,
    )!.store_bar_title(getStoreCategory(context));
  }

  @override
  String getStoreCategory(BuildContext context) {
    return AppLocalizations.of(context)!.module_supplier_name;
  }

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_SUPPLIERS;
  }
}

abstract class CategoriesConstants {
  String getTitle();
  String getLabelText();
  String getHinterText();
  String getNaameValidatorText();
  String getSaveSuccessText();
}

class StoreCategoriesConstants extends CategoriesConstants {
  @override
  String getTitle() {
    return "Ajouter Une Category de Store";
  }

  @override
  String getHinterText() {
    return "Veuillez saisir le nom de la Categorie de Store";
  }

  @override
  String getLabelText() {
    return "Nom de la Categorie de Store";
  }

  @override
  String getNaameValidatorText() {
    return 'Le Nom est Obligatoire';
  }

  @override
  String getSaveSuccessText() {
    return "Novelle Categorie Ajouter avec succes!";
  }
}

class MoveGuiCollections {
  static final String COLLECTION_CATEGORIES = 'categories_collection';
  static final String COLLECTION_SUPPLIERS = 'suppliers_collection';
  static final String COLLECTION_INGREDIENTS = 'ingredients_collection';
  static final String COLLECTION_RECIPES = 'recipes_collection';
  static final String COLLECTION_PRODUCTS = 'products_collection';
  static final String COLLECTION_RESTAURANTS_MENUS = 'restaurants_menus_collection';
  static final String COLLECTION_RESTAURANTS = 'restaurants_collection';
  static final String COLLECTION_RESTAURANTS_TYPES = 'restaurants_types_collection';
  static final String COLLECTION_STORE_CATEGORIES = 'store_categories_collection';
  static final String COLLECTION_PASTRIES = 'pastries_collection';
  static final String COLLECTION_SUPER_MARKETS = 'superMarkts_collection';
  static final String COLLECTION_PRESSINGS = 'pressings_collection';
  static final String COLLECTION_PROFESSIONNELS = 'professionnels_collection';
  static final String COLLECTION_EMPLOYEES = 'employees_collection';
  static final String COLLECTION_USERS = 'users_collection';
  static final String COLLECTION_MANAGERS = 'managers_collection';
  static final String COLLECTION_DRIVERS = 'drivers_collection';
  static final String COLLECTION_ORDERS = 'orders_collection';
  static final String COLLECTION_PRESSING_ORDERS = 'pressing_orders_collection';
  static final String COLLECTION_ACTIVITIES = 'activities_collection';
  static final String COLLECTION_PHARMACIES = 'pharmacies_collection';
  static final String COLLECTION_RECENTE_CTIVITES = 'activity_logs';
  static final String COLLECTION_ESTABLISHMENTS_MEMBERS = 'establishment_members_collection';
  static final String COLLECTION_ESTABLISHMENTS_SERVICES = 'services';
  static final String COLLECTION_PRESSINGS_SERVICES_TYPES = 'pressing_services_types_collection';
   static final String COLLECTION_ESTABLISHMENT_DISCOVERY = 'establishment_dicovery_collection';
    static final String COLLECTION_USER_CART = 'cart';

}
