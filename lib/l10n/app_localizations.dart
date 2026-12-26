import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:intl/intl.dart' as intl;
import 'package:material_ui/material_ui.dart';

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @service_active_title.
  ///
  /// In en, this message translates to:
  /// **'Service enabled'**
  String get service_active_title;

  /// No description provided for @status_actif.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get status_actif;

  /// No description provided for @status_inactif.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get status_inactif;

  /// No description provided for @service_deactive_title.
  ///
  /// In en, this message translates to:
  /// **'Service disabled'**
  String get service_deactive_title;

  /// No description provided for @service_active_descrip.
  ///
  /// In en, this message translates to:
  /// **'The service will be visible and available for ordering.'**
  String get service_active_descrip;

  /// No description provided for @service_deactive_descrip.
  ///
  /// In en, this message translates to:
  /// **'The service will not be visible and will not be available for ordering.'**
  String get service_deactive_descrip;

  /// No description provided for @delete_pressing_service_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Service'**
  String get delete_pressing_service_title;

  /// No description provided for @delete_pressing_service_question.
  ///
  /// In en, this message translates to:
  /// **'Would you like to delete this Service ?'**
  String get delete_pressing_service_question;

  /// No description provided for @delete_pressing_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Dry Cleaner'**
  String get delete_pressing_title;

  /// No description provided for @delete_pressing_question.
  ///
  /// In en, this message translates to:
  /// **'Would you like to delete this Dry Cleaner ?'**
  String get delete_pressing_question;

  /// No description provided for @commune_title.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get commune_title;

  /// No description provided for @gender_masculin.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get gender_masculin;

  /// No description provided for @gender_female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get gender_female;

  /// No description provided for @open_hours_title.
  ///
  /// In en, this message translates to:
  /// **'Open Hours'**
  String get open_hours_title;

  /// No description provided for @open_hours_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Specify the days and times when the dry cleaner accepts orders.'**
  String get open_hours_sub_title;

  /// No description provided for @open_hours_open_title.
  ///
  /// In en, this message translates to:
  /// **'Le {category} is open today'**
  String open_hours_open_title(Object category);

  /// No description provided for @open_hours_close_title.
  ///
  /// In en, this message translates to:
  /// **'Le {category} is close today'**
  String open_hours_close_title(Object category);

  /// No description provided for @store_services_title.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get store_services_title;

  /// No description provided for @is_loding_text.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get is_loding_text;

  /// No description provided for @admin_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Admin Configuration'**
  String get admin_bar_title;

  /// No description provided for @admin_add_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Add Admin'**
  String get admin_add_bar_title;

  /// No description provided for @admin_all_bar_title.
  ///
  /// In en, this message translates to:
  /// **'All Admins'**
  String get admin_all_bar_title;

  /// No description provided for @admin_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Administrator Informations'**
  String get admin_add_dashboard_title;

  /// No description provided for @admin_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add Administrators Informations details'**
  String get admin_add_dashboard_sub_title;

  /// No description provided for @employe_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Employe Configuration'**
  String get employe_bar_title;

  /// No description provided for @employe_add_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Add Employe'**
  String get employe_add_bar_title;

  /// No description provided for @employe_all_bar_title.
  ///
  /// In en, this message translates to:
  /// **'All Employes'**
  String get employe_all_bar_title;

  /// No description provided for @employe_all_bar_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Employees liste and Roles'**
  String get employe_all_bar_subtitle;

  /// No description provided for @employe_status_actf.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get employe_status_actf;

  /// No description provided for @employe_status_non_actf.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get employe_status_non_actf;

  /// No description provided for @employe_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Employe Informations'**
  String get employe_add_dashboard_title;

  /// No description provided for @employe_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add Employes Informations details'**
  String get employe_add_dashboard_sub_title;

  /// No description provided for @manager_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Manager Configuration'**
  String get manager_bar_title;

  /// No description provided for @manager_add_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Add Manager'**
  String get manager_add_bar_title;

  /// No description provided for @manager_all_bar_title.
  ///
  /// In en, this message translates to:
  /// **'All Manager'**
  String get manager_all_bar_title;

  /// No description provided for @manager_status_actf.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get manager_status_actf;

  /// No description provided for @manager_status_non_actf.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get manager_status_non_actf;

  /// No description provided for @manager_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Manager Informations'**
  String get manager_add_dashboard_title;

  /// No description provided for @manager_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add Manager Informations details'**
  String get manager_add_dashboard_sub_title;

  /// No description provided for @driver_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Driver Configuration'**
  String get driver_bar_title;

  /// No description provided for @driver_add_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Add Driver'**
  String get driver_add_bar_title;

  /// No description provided for @driver_all_bar_title.
  ///
  /// In en, this message translates to:
  /// **'All Drivers'**
  String get driver_all_bar_title;

  /// No description provided for @driver_status_actf.
  ///
  /// In en, this message translates to:
  /// **'Actif'**
  String get driver_status_actf;

  /// No description provided for @driver_status_non_actf.
  ///
  /// In en, this message translates to:
  /// **'Inactif'**
  String get driver_status_non_actf;

  /// No description provided for @pressing_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Configuration dry Cleaner '**
  String get pressing_bar_title;

  /// No description provided for @pressing_service_washing.
  ///
  /// In en, this message translates to:
  /// **'Washing'**
  String get pressing_service_washing;

  /// No description provided for @pressing_service_dry_cleaning.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaning'**
  String get pressing_service_dry_cleaning;

  /// No description provided for @pressing_service_ironing.
  ///
  /// In en, this message translates to:
  /// **'Ironing'**
  String get pressing_service_ironing;

  /// No description provided for @pressing_service_laundry.
  ///
  /// In en, this message translates to:
  /// **'Laundry '**
  String get pressing_service_laundry;

  /// No description provided for @pressing_service_folding.
  ///
  /// In en, this message translates to:
  /// **'Folding'**
  String get pressing_service_folding;

  /// No description provided for @pressing_service_stain_removal.
  ///
  /// In en, this message translates to:
  /// **'Stain Removal'**
  String get pressing_service_stain_removal;

  /// No description provided for @pressing_service_service_express.
  ///
  /// In en, this message translates to:
  /// **'Service express'**
  String get pressing_service_service_express;

  /// No description provided for @pressing_service_home_laundry.
  ///
  /// In en, this message translates to:
  /// **'Home Laundry'**
  String get pressing_service_home_laundry;

  /// No description provided for @pressing_service_work_clothing.
  ///
  /// In en, this message translates to:
  /// **'Care of Work Clothing'**
  String get pressing_service_work_clothing;

  /// No description provided for @pressing_service_delicate_fabrics.
  ///
  /// In en, this message translates to:
  /// **'Care of Delicate Fabrics'**
  String get pressing_service_delicate_fabrics;

  /// No description provided for @pressing_service_washing_descrip.
  ///
  /// In en, this message translates to:
  /// **'Washing clothes with water'**
  String get pressing_service_washing_descrip;

  /// No description provided for @pressing_service_dry_cleaning_descrip.
  ///
  /// In en, this message translates to:
  /// **'Special cleaning for delicate fabrics'**
  String get pressing_service_dry_cleaning_descrip;

  /// No description provided for @pressing_service_ironing_descrip.
  ///
  /// In en, this message translates to:
  /// **'Remove wrinkles with an iron or a press'**
  String get pressing_service_ironing_descrip;

  /// No description provided for @pressing_service_laundry_descrip.
  ///
  /// In en, this message translates to:
  /// **'Full-service laundry and dry cleaning'**
  String get pressing_service_laundry_descrip;

  /// No description provided for @pressing_service_folding_descrip.
  ///
  /// In en, this message translates to:
  /// **'Clothes folded after washing'**
  String get pressing_service_folding_descrip;

  /// No description provided for @pressing_service_stain_removal_descrip.
  ///
  /// In en, this message translates to:
  /// **'Stain removal'**
  String get pressing_service_stain_removal_descrip;

  /// No description provided for @pressing_service_service_express_descrip.
  ///
  /// In en, this message translates to:
  /// **'Same-day express cleaning'**
  String get pressing_service_service_express_descrip;

  /// No description provided for @pressing_service_home_laundry_descrip.
  ///
  /// In en, this message translates to:
  /// **'Sheets, blankets, curtains, etc...'**
  String get pressing_service_home_laundry_descrip;

  /// No description provided for @pressing_service_work_clothing_descrip.
  ///
  /// In en, this message translates to:
  /// **'Uniforms, Suits, Work Clothes'**
  String get pressing_service_work_clothing_descrip;

  /// No description provided for @pressing_service_delicate_fabrics_descrip.
  ///
  /// In en, this message translates to:
  /// **'Silk, Wool, Leather, Evening gowns, etc...'**
  String get pressing_service_delicate_fabrics_descrip;

  /// No description provided for @pressing_service_labelText.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get pressing_service_labelText;

  /// No description provided for @pressing_service_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get pressing_service_hinterText;

  /// No description provided for @pressing_service_price_labelText.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get pressing_service_price_labelText;

  /// No description provided for @pressing_service_price_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Product Price'**
  String get pressing_service_price_hinterText;

  /// No description provided for @pressing_service_price_min_labelText.
  ///
  /// In en, this message translates to:
  /// **'Minimum Price'**
  String get pressing_service_price_min_labelText;

  /// No description provided for @pressing_service_price_min_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Minimum Product Price'**
  String get pressing_service_price_min_hinterText;

  /// No description provided for @pressing_service_price_max_labelText.
  ///
  /// In en, this message translates to:
  /// **'Maximum Price'**
  String get pressing_service_price_max_labelText;

  /// No description provided for @pressing_service_price_max_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Maximum Product Price'**
  String get pressing_service_price_max_hinterText;

  /// No description provided for @pressing_service_type_labelText.
  ///
  /// In en, this message translates to:
  /// **'Type of Service'**
  String get pressing_service_type_labelText;

  /// No description provided for @pressing_services_types_title.
  ///
  /// In en, this message translates to:
  /// **'Types of Services'**
  String get pressing_services_types_title;

  /// No description provided for @pressing_services_types_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Define the available service categories'**
  String get pressing_services_types_subtitle;

  /// No description provided for @pressing_services_types_all_title.
  ///
  /// In en, this message translates to:
  /// **'All services types'**
  String get pressing_services_types_all_title;

  /// No description provided for @pressing_services_types_all_descrip.
  ///
  /// In en, this message translates to:
  /// **'All services types '**
  String get pressing_services_types_all_descrip;

  /// No description provided for @pressing_service_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No Service found'**
  String get pressing_service_empty_title;

  /// No description provided for @pressing_service_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please Create a new Service or update existing services.'**
  String get pressing_service_empty_subtitle;

  /// No description provided for @pressing_problem_hours_non_configured.
  ///
  /// In en, this message translates to:
  /// **'Schedules not configured'**
  String get pressing_problem_hours_non_configured;

  /// No description provided for @pressing_problem_service_non_configured.
  ///
  /// In en, this message translates to:
  /// **'No services configured or Active'**
  String get pressing_problem_service_non_configured;

  /// No description provided for @pressing_proble_staff_employe.
  ///
  /// In en, this message translates to:
  /// **'No Employe assigned'**
  String get pressing_proble_staff_employe;

  /// No description provided for @pressing_proble_staff_manager.
  ///
  /// In en, this message translates to:
  /// **'No Manager assigned'**
  String get pressing_proble_staff_manager;

  /// No description provided for @pressing_proble_staff_owner.
  ///
  /// In en, this message translates to:
  /// **'No Owner assigned'**
  String get pressing_proble_staff_owner;

  /// No description provided for @pressing_problem_incomplete_infos.
  ///
  /// In en, this message translates to:
  /// **'Incompleted Dry Cleaning Informations'**
  String get pressing_problem_incomplete_infos;

  /// No description provided for @pressing_incomplete_no_problem_subtitle.
  ///
  /// In en, this message translates to:
  /// **'All configurations are completed'**
  String get pressing_incomplete_no_problem_subtitle;

  /// No description provided for @pressing_service_configured.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaners configured'**
  String get pressing_service_configured;

  /// No description provided for @tab_header_produit_title.
  ///
  /// In en, this message translates to:
  /// **'Prodruct'**
  String get tab_header_produit_title;

  /// No description provided for @tab_header_price_title.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get tab_header_price_title;

  /// No description provided for @tab_header_invoicing_title.
  ///
  /// In en, this message translates to:
  /// **'Invoicing'**
  String get tab_header_invoicing_title;

  /// No description provided for @tab_header_duration_title.
  ///
  /// In en, this message translates to:
  /// **'Time limit'**
  String get tab_header_duration_title;

  /// No description provided for @tab_header_status_title.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get tab_header_status_title;

  /// No description provided for @tab_header_actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get tab_header_actions;

  /// No description provided for @tab_header_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get tab_header_name;

  /// No description provided for @tab_header_problem.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get tab_header_problem;

  /// No description provided for @pressing_service_search_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Search for a service'**
  String get pressing_service_search_hinterText;

  /// No description provided for @pressing_search_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Search for a Dry Laundry'**
  String get pressing_search_hinterText;

  /// No description provided for @pressing_service_type_search_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Search for a service type'**
  String get pressing_service_type_search_hinterText;

  /// No description provided for @pressing_service_estimated_duration_labelText.
  ///
  /// In en, this message translates to:
  /// **'Estimated Duration'**
  String get pressing_service_estimated_duration_labelText;

  /// No description provided for @pressing_service_estimated_duration_hinterText.
  ///
  /// In en, this message translates to:
  /// **'Ex. 24h'**
  String get pressing_service_estimated_duration_hinterText;

  /// No description provided for @pressing_service_tarification_title.
  ///
  /// In en, this message translates to:
  /// **'Tarification'**
  String get pressing_service_tarification_title;

  /// No description provided for @pressing_service_info_title.
  ///
  /// In en, this message translates to:
  /// **'Service Information'**
  String get pressing_service_info_title;

  /// No description provided for @pressing_services_pricing_type_title.
  ///
  /// In en, this message translates to:
  /// **'Pricing Type'**
  String get pressing_services_pricing_type_title;

  /// No description provided for @pressig_details_title.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaner Details'**
  String get pressig_details_title;

  /// No description provided for @pressing_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaner Management'**
  String get pressing_dashboard_title;

  /// No description provided for @pressing_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Global administration of MoveGui dry cleaners'**
  String get pressing_dashboard_sub_title;

  /// No description provided for @pressing_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Add a Dry Cleaner'**
  String get pressing_add_dashboard_title;

  /// No description provided for @pressing_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add the business details, contacts and services.'**
  String get pressing_add_dashboard_sub_title;

  /// No description provided for @pressing_all_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaners Liste'**
  String get pressing_all_dashboard_title;

  /// No description provided for @pressing_all_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'View and manage registed Dry Cleaners'**
  String get pressing_all_dashboard_sub_title;

  /// No description provided for @pressing_services_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Laundry  Services'**
  String get pressing_services_dashboard_title;

  /// No description provided for @pressing_services_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add the services, offerings, categories and tariffs proposed by the dry cleaner'**
  String get pressing_services_dashboard_sub_title;

  /// No description provided for @pressing_service_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Add a Service'**
  String get pressing_service_add_dashboard_title;

  /// No description provided for @pressing_service_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add the services, offerings, categories and tariffs proposed by the dry cleaner'**
  String get pressing_service_add_dashboard_sub_title;

  /// No description provided for @pressing_service_type_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Add a Service Type'**
  String get pressing_service_type_add_dashboard_title;

  /// No description provided for @pressing_service_type_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add the types of services offered by your dry cleaner'**
  String get pressing_service_type_add_dashboard_sub_title;

  /// No description provided for @pressing_hours_open_sub_text.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaner is open today'**
  String get pressing_hours_open_sub_text;

  /// No description provided for @pressing_hours_close_sub_text.
  ///
  /// In en, this message translates to:
  /// **'Dry cleaner is close today'**
  String get pressing_hours_close_sub_text;

  /// No description provided for @restaurant_add_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Add Restaurant'**
  String get restaurant_add_bar_title;

  /// No description provided for @restaurant_all_bar_title.
  ///
  /// In en, this message translates to:
  /// **'All Restaurants'**
  String get restaurant_all_bar_title;

  /// No description provided for @restaurant_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Configuration Restaurant'**
  String get restaurant_bar_title;

  /// Add a new {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Add a {storeCategory}'**
  String store_add_bar_title(Object storeCategory);

  /// View all {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'All the {storeCategory}'**
  String store_all_bar_title(Object storeCategory);

  /// Panneau de Configuration {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Configuration {storeCategory}'**
  String store_bar_title(Object storeCategory);

  /// Adress of the {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Please enter the adress of {storeCategory}'**
  String store_adress_hinter_text(Object storeCategory);

  /// Please enter a few words to describe your business
  ///
  /// In en, this message translates to:
  /// **'Please enter the description {storeCategory}'**
  String store_description_hinter_text(Object storeCategory);

  /// email of the {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Please Enter the email of the {storeCategory}'**
  String store_email_hinter_text(Object storeCategory);

  /// Name of the {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Please Enter the name of the {storeCategory}'**
  String store_name_hinter_text(Object storeCategory);

  /// Name of the {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Name of the{storeCategory}'**
  String store_name_label(Object storeCategory);

  /// Phone number of the {storeCategory}
  ///
  /// In en, this message translates to:
  /// **'Please Enter the phone number of the {storeCategory}'**
  String store_phone_hinter_text(Object storeCategory);

  /// success message
  ///
  /// In en, this message translates to:
  /// **'{storeCategory} addedd successfully'**
  String store_add_success_message(Object storeCategory);

  /// message de succes
  ///
  /// In en, this message translates to:
  /// **'{storeCategory} successfully updated'**
  String store_edit_success_message(Object storeCategory);

  /// Type of {storeCategory]
  ///
  /// In en, this message translates to:
  /// **'Type {storeCategory}'**
  String store_type(Object storeCategory);

  /// No description provided for @store_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get store_open;

  /// No description provided for @store_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get store_close;

  /// No description provided for @store_opening.
  ///
  /// In en, this message translates to:
  /// **'Ouverture'**
  String get store_opening;

  /// No description provided for @store_closure.
  ///
  /// In en, this message translates to:
  /// **'Closure'**
  String get store_closure;

  /// No description provided for @store_information_title.
  ///
  /// In en, this message translates to:
  /// **'Generales Informations'**
  String get store_information_title;

  /// No description provided for @store_information_subtitle.
  ///
  /// In en, this message translates to:
  /// **'name, description and  status'**
  String get store_information_subtitle;

  /// No description provided for @store_contact_title.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get store_contact_title;

  /// No description provided for @store_contact_subtitle.
  ///
  /// In en, this message translates to:
  /// **'email, phone, fax etc..'**
  String get store_contact_subtitle;

  /// No description provided for @store_adress_title.
  ///
  /// In en, this message translates to:
  /// **'Principal Adress'**
  String get store_adress_title;

  /// No description provided for @store_adress_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Localisation and Adress type'**
  String get store_adress_subtitle;

  /// No description provided for @description_title.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description_title;

  /// No description provided for @description_hint_text.
  ///
  /// In en, this message translates to:
  /// **'Please enter the Description'**
  String get description_hint_text;

  /// Text for search Button
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search_title;

  /// the adress label
  ///
  /// In en, this message translates to:
  /// **'Adress'**
  String get company_adresse_label;

  /// the phone label
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get company_label_phone;

  /// the Email label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get company_label_email;

  /// No description provided for @success_send_message_title.
  ///
  /// In en, this message translates to:
  /// **'Message send'**
  String get success_send_message_title;

  /// No description provided for @success_send_message_message.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your message'**
  String get success_send_message_message;

  /// No description provided for @success_registration_new_user.
  ///
  /// In en, this message translates to:
  /// **'Your account has been successfully created'**
  String get success_registration_new_user;

  /// No description provided for @success_login_message.
  ///
  /// In en, this message translates to:
  /// **'Login successful'**
  String get success_login_message;

  /// No description provided for @success_login_reset_password.
  ///
  /// In en, this message translates to:
  /// **'Lien envoyé avec Succes'**
  String get success_login_reset_password;

  /// No description provided for @login_forget_password_txt.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we will send you a link to reset your password '**
  String get login_forget_password_txt;

  /// No description provided for @error_send_mail_title.
  ///
  /// In en, this message translates to:
  /// **'Authentication Error'**
  String get error_send_mail_title;

  /// No description provided for @error_send_mail_message.
  ///
  /// In en, this message translates to:
  /// **'You must sign before using this functionnality'**
  String get error_send_mail_message;

  /// No description provided for @error_input_hint_message.
  ///
  /// In en, this message translates to:
  /// **'Please write your message.'**
  String get error_input_hint_message;

  /// No description provided for @error_firebase_initialisation.
  ///
  /// In en, this message translates to:
  /// **'FirebaseAuth initialization failed:'**
  String get error_firebase_initialisation;

  /// No description provided for @error_login_message.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get error_login_message;

  /// No description provided for @error_register_title.
  ///
  /// In en, this message translates to:
  /// **'Registration Error'**
  String get error_register_title;

  /// No description provided for @error_register_with_phone_message.
  ///
  /// In en, this message translates to:
  /// **'We were unable to register your phone number. Please try again !'**
  String get error_register_with_phone_message;

  /// No description provided for @error_application.
  ///
  /// In en, this message translates to:
  /// **'We have more then one Super Admin'**
  String get error_application;

  /// No description provided for @error_register_with_email_message.
  ///
  /// In en, this message translates to:
  /// **'We were unable to register your email. Please try again !'**
  String get error_register_with_email_message;

  /// No description provided for @error_authorization.
  ///
  /// In en, this message translates to:
  /// **'Not Authorize'**
  String get error_authorization;

  /// No description provided for @error_occur.
  ///
  /// In en, this message translates to:
  /// **'An error Occured'**
  String get error_occur;

  /// No description provided for @error_send_formular.
  ///
  /// In en, this message translates to:
  /// **'Please Complete the formular '**
  String get error_send_formular;

  /// No description provided for @error_show_formular_title.
  ///
  /// In en, this message translates to:
  /// **'Error Page'**
  String get error_show_formular_title;

  /// No description provided for @error_show_formular.
  ///
  /// In en, this message translates to:
  /// **'An Error happen when loading the page'**
  String get error_show_formular;

  /// No description provided for @error_no_user_connected_title.
  ///
  /// In en, this message translates to:
  /// **'Authentication Error'**
  String get error_no_user_connected_title;

  /// No description provided for @error_no_user_connected_message.
  ///
  /// In en, this message translates to:
  /// **'No user is currently signed in.'**
  String get error_no_user_connected_message;

  /// No description provided for @error_duree_invalide.
  ///
  /// In en, this message translates to:
  /// **'Invalid duration'**
  String get error_duree_invalide;

  /// No description provided for @error_loading_orders.
  ///
  /// In en, this message translates to:
  /// **'Impossible loading orders'**
  String get error_loading_orders;

  /// No description provided for @tooltip_duree_invalide.
  ///
  /// In en, this message translates to:
  /// **'Please enter a duration'**
  String get tooltip_duree_invalide;

  /// No description provided for @tooltip_dashboard_menu_overview.
  ///
  /// In en, this message translates to:
  /// **'Dashboard overview'**
  String get tooltip_dashboard_menu_overview;

  /// No description provided for @tooltip_dashboard_menu_marketplace.
  ///
  /// In en, this message translates to:
  /// **'Access the marketplace'**
  String get tooltip_dashboard_menu_marketplace;

  /// No description provided for @tooltip_dashboard_menu_establishments.
  ///
  /// In en, this message translates to:
  /// **'Manage establishments'**
  String get tooltip_dashboard_menu_establishments;

  /// No description provided for @tooltip_dashboard_menu_all_establishments.
  ///
  /// In en, this message translates to:
  /// **'View all establishments'**
  String get tooltip_dashboard_menu_all_establishments;

  /// No description provided for @tooltip_dashboard_menu_pressings.
  ///
  /// In en, this message translates to:
  /// **'Manage dry cleaners'**
  String get tooltip_dashboard_menu_pressings;

  /// No description provided for @tooltip_dashboard_menu_all_pressings.
  ///
  /// In en, this message translates to:
  /// **'View all dry cleaners'**
  String get tooltip_dashboard_menu_all_pressings;

  /// No description provided for @tooltip_dashboard_menu_add_pressing.
  ///
  /// In en, this message translates to:
  /// **'Add a new dry cleaner'**
  String get tooltip_dashboard_menu_add_pressing;

  /// No description provided for @tooltip_dashboard_menu_service_types.
  ///
  /// In en, this message translates to:
  /// **'Manage service types'**
  String get tooltip_dashboard_menu_service_types;

  /// No description provided for @label_login_facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get label_login_facebook;

  /// No description provided for @label_login_google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get label_login_google;

  /// No description provided for @btn_close_label.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get btn_close_label;

  /// No description provided for @btn_send_label.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get btn_send_label;

  /// No description provided for @btn_register_label.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get btn_register_label;

  /// No description provided for @btn_cancel_label.
  ///
  /// In en, this message translates to:
  /// **'Annuler'**
  String get btn_cancel_label;

  /// No description provided for @btn_add_contact.
  ///
  /// In en, this message translates to:
  /// **'Add a Contact'**
  String get btn_add_contact;

  /// No description provided for @btn_add_adress.
  ///
  /// In en, this message translates to:
  /// **'Add Adress'**
  String get btn_add_adress;

  /// No description provided for @btn_update_adress.
  ///
  /// In en, this message translates to:
  /// **'Update Adress'**
  String get btn_update_adress;

  /// No description provided for @btn_add_pressing_service.
  ///
  /// In en, this message translates to:
  /// **'Add a Service'**
  String get btn_add_pressing_service;

  /// No description provided for @btn_create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get btn_create;

  /// No description provided for @btn_add_pressing.
  ///
  /// In en, this message translates to:
  /// **'Add a Dry Cleaner'**
  String get btn_add_pressing;

  /// No description provided for @btn_add_admin.
  ///
  /// In en, this message translates to:
  /// **'Add an Administrator'**
  String get btn_add_admin;

  /// No description provided for @btn_add_owner.
  ///
  /// In en, this message translates to:
  /// **'Add an Owner'**
  String get btn_add_owner;

  /// No description provided for @btn_add_manager.
  ///
  /// In en, this message translates to:
  /// **'Add a Manager'**
  String get btn_add_manager;

  /// No description provided for @btn_add_employe.
  ///
  /// In en, this message translates to:
  /// **'Add an Employé(e)'**
  String get btn_add_employe;

  /// No description provided for @btn_all.
  ///
  /// In en, this message translates to:
  /// **'Show All'**
  String get btn_all;

  /// No description provided for @btn_all_cleaners.
  ///
  /// In en, this message translates to:
  /// **'My Dry Cleaners'**
  String get btn_all_cleaners;

  /// No description provided for @btn_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get btn_delete;

  /// No description provided for @btn_update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get btn_update;

  /// No description provided for @btn_delete_adress.
  ///
  /// In en, this message translates to:
  /// **'Delete the adress'**
  String get btn_delete_adress;

  /// No description provided for @btn_delete_image.
  ///
  /// In en, this message translates to:
  /// **'Delete image'**
  String get btn_delete_image;

  /// No description provided for @btn_delete_contact.
  ///
  /// In en, this message translates to:
  /// **'Delete the contact'**
  String get btn_delete_contact;

  /// No description provided for @btn_back.
  ///
  /// In en, this message translates to:
  /// **'back'**
  String get btn_back;

  /// No description provided for @btn_types_services.
  ///
  /// In en, this message translates to:
  /// **'Types of Services'**
  String get btn_types_services;

  /// No description provided for @btn_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get btn_yes;

  /// No description provided for @btn_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get btn_no;

  /// No description provided for @btn_configure.
  ///
  /// In en, this message translates to:
  /// **'Configure'**
  String get btn_configure;

  /// No description provided for @btn_manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get btn_manage;

  /// No description provided for @btn_see.
  ///
  /// In en, this message translates to:
  /// **'See'**
  String get btn_see;

  /// No description provided for @btn_add_pressing_service_type.
  ///
  /// In en, this message translates to:
  /// **'Add a type'**
  String get btn_add_pressing_service_type;

  /// No description provided for @verify_otp.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get verify_otp;

  /// No description provided for @resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resend_code;

  /// No description provided for @form_contact_title.
  ///
  /// In en, this message translates to:
  /// **'Contact Form:'**
  String get form_contact_title;

  /// No description provided for @input_hint_first_name.
  ///
  /// In en, this message translates to:
  /// **'Firstname'**
  String get input_hint_first_name;

  /// No description provided for @input_hint_last_name.
  ///
  /// In en, this message translates to:
  /// **'Lastname'**
  String get input_hint_last_name;

  /// No description provided for @input_hint_adress_email.
  ///
  /// In en, this message translates to:
  /// **'Email Adress'**
  String get input_hint_adress_email;

  /// No description provided for @input_hint_message.
  ///
  /// In en, this message translates to:
  /// **'Your Message...'**
  String get input_hint_message;

  /// No description provided for @input_hint_adress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get input_hint_adress;

  /// No description provided for @input_hint_middle_name.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get input_hint_middle_name;

  /// No description provided for @input_hint_quartier.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get input_hint_quartier;

  /// No description provided for @input_hint_longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get input_hint_longitude;

  /// No description provided for @input_hint_latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get input_hint_latitude;

  /// No description provided for @input_hint_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get input_hint_phone;

  /// No description provided for @input_hint_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get input_hint_password;

  /// No description provided for @input_hint_confirm_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get input_hint_confirm_password;

  /// No description provided for @input_hint_pressing_name.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaner Name'**
  String get input_hint_pressing_name;

  /// No description provided for @input_hint_description_pressing.
  ///
  /// In en, this message translates to:
  /// **'Description of the Dry Cleaner'**
  String get input_hint_description_pressing;

  /// No description provided for @input_hint_birthdate_error_msg.
  ///
  /// In en, this message translates to:
  /// **'Please select your birthdate.'**
  String get input_hint_birthdate_error_msg;

  /// No description provided for @input_hint_birthdate.
  ///
  /// In en, this message translates to:
  /// **'Select birthdate'**
  String get input_hint_birthdate;

  /// No description provided for @input_hint_select_birthdate.
  ///
  /// In en, this message translates to:
  /// **'Please select your birthdate'**
  String get input_hint_select_birthdate;

  /// No description provided for @movegui_info_title.
  ///
  /// In en, this message translates to:
  /// **'MoveGui – Motorcycle Delivery & Transport in Guinea'**
  String get movegui_info_title;

  /// No description provided for @movegui_info_text_1.
  ///
  /// In en, this message translates to:
  /// **'MoveGui is an innovative company specialising in food delivery and motorcycle transport in Guinea.Our mission is to make delivery more accessible, more transparent and more affordable for everyone.'**
  String get movegui_info_text_1;

  /// No description provided for @movegui_info_text_2.
  ///
  /// In en, this message translates to:
  /// **'We offer a fixed price for every journey, regardless of the distance, ensuring complete transparency for our customers.No more price surprises – just a fast, reliable and straightforward service..'**
  String get movegui_info_text_2;

  /// No description provided for @movegui_info_text_3.
  ///
  /// In en, this message translates to:
  /// **'Thanks to our partnerships with local restaurants, we offer low-cost deliveries whilst supporting the local economy.MoveGui is the perfect blend of technology, accessibility and efficiency.'**
  String get movegui_info_text_3;

  /// No description provided for @movegui_panel.
  ///
  /// In en, this message translates to:
  /// **'Movegui Configuration Panel'**
  String get movegui_panel;

  /// No description provided for @movegui_panel_mobile.
  ///
  /// In en, this message translates to:
  /// **'Configuration Panel'**
  String get movegui_panel_mobile;

  /// No description provided for @deactivate_button_title.
  ///
  /// In en, this message translates to:
  /// **'Service Unavailable '**
  String get deactivate_button_title;

  /// No description provided for @deactivate_button_message.
  ///
  /// In en, this message translates to:
  /// **'Service currently unavailable'**
  String get deactivate_button_message;

  /// No description provided for @deactivate_button_attach_message.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get deactivate_button_attach_message;

  /// No description provided for @activate_button_attach_message.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get activate_button_attach_message;

  /// No description provided for @module_courses_name.
  ///
  /// In en, this message translates to:
  /// **'Races'**
  String get module_courses_name;

  /// No description provided for @module_restaurant_name.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get module_restaurant_name;

  /// No description provided for @module_patisserie_name.
  ///
  /// In en, this message translates to:
  /// **'Pastry shop'**
  String get module_patisserie_name;

  /// No description provided for @module_supermarche_name.
  ///
  /// In en, this message translates to:
  /// **'Super Market'**
  String get module_supermarche_name;

  /// No description provided for @module_supplier_name.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get module_supplier_name;

  /// No description provided for @module_pressing_name.
  ///
  /// In en, this message translates to:
  /// **'Dry cleaning'**
  String get module_pressing_name;

  /// No description provided for @pricingPerItem.
  ///
  /// In en, this message translates to:
  /// **'Per item'**
  String get pricingPerItem;

  /// No description provided for @pricingPerKg.
  ///
  /// In en, this message translates to:
  /// **'Per kilogram'**
  String get pricingPerKg;

  /// No description provided for @pricingFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get pricingFixed;

  /// No description provided for @module_discovery_name.
  ///
  /// In en, this message translates to:
  /// **'Discovery'**
  String get module_discovery_name;

  /// No description provided for @module_boulangerie_name.
  ///
  /// In en, this message translates to:
  /// **'Bakery'**
  String get module_boulangerie_name;

  /// No description provided for @module_pharmacy_name.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get module_pharmacy_name;

  /// No description provided for @module_beauty_name.
  ///
  /// In en, this message translates to:
  /// **'Beauty & Care'**
  String get module_beauty_name;

  /// No description provided for @module_store_name.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get module_store_name;

  /// No description provided for @module_shop_name.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get module_shop_name;

  /// No description provided for @module_wholesaler_name.
  ///
  /// In en, this message translates to:
  /// **'Wholesaler'**
  String get module_wholesaler_name;

  /// No description provided for @module_professional_name.
  ///
  /// In en, this message translates to:
  /// **'Professions'**
  String get module_professional_name;

  /// No description provided for @module_fast_food_name.
  ///
  /// In en, this message translates to:
  /// **'Fast Food'**
  String get module_fast_food_name;

  /// No description provided for @module_category_name.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get module_category_name;

  /// No description provided for @module_ingredient_name.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get module_ingredient_name;

  /// No description provided for @module_pastry_name.
  ///
  /// In en, this message translates to:
  /// **'Pastry'**
  String get module_pastry_name;

  /// No description provided for @module_product_name.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get module_product_name;

  /// No description provided for @module_recipe_name.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get module_recipe_name;

  /// No description provided for @module_super_market_name.
  ///
  /// In en, this message translates to:
  /// **'Super Market'**
  String get module_super_market_name;

  /// No description provided for @module_admin_name.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get module_admin_name;

  /// No description provided for @module_employe_name.
  ///
  /// In en, this message translates to:
  /// **'Employe'**
  String get module_employe_name;

  /// No description provided for @module_manager_name.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get module_manager_name;

  /// No description provided for @module_deliver_name.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get module_deliver_name;

  /// No description provided for @module_owner_name.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get module_owner_name;

  /// No description provided for @module_add_name.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get module_add_name;

  /// No description provided for @module_services_name.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get module_services_name;

  /// No description provided for @module_other_name.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get module_other_name;

  /// No description provided for @module_configuration_title.
  ///
  /// In en, this message translates to:
  /// **'Configuration Modules'**
  String get module_configuration_title;

  /// No description provided for @module_configuration_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure the global settings related to MoveGui pressings.'**
  String get module_configuration_subtitle;

  /// No description provided for @module_configuration_to_complete_title.
  ///
  /// In en, this message translates to:
  /// **'Configuration to complete'**
  String get module_configuration_to_complete_title;

  /// No description provided for @module_configuration_to_complete_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Some {pressings} need your attention.'**
  String module_configuration_to_complete_subtitle(Object pressings);

  /// No description provided for @module_configuration_item_pressing_title.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaners'**
  String get module_configuration_item_pressing_title;

  /// No description provided for @module_configuration_item_pressing_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage information and the status of dry cleaners.'**
  String get module_configuration_item_pressing_subtitle;

  /// No description provided for @module_configuration_item_pressing_type_service_title.
  ///
  /// In en, this message translates to:
  /// **'Services Types Configured'**
  String get module_configuration_item_pressing_type_service_title;

  /// No description provided for @module_configuration_item_pressing_type_service_subtitle.
  ///
  /// In en, this message translates to:
  /// **'View the types of services that have been configured.'**
  String get module_configuration_item_pressing_type_service_subtitle;

  /// No description provided for @module_configuration_item_pressing_open_hours_title.
  ///
  /// In en, this message translates to:
  /// **'Open Hours'**
  String get module_configuration_item_pressing_open_hours_title;

  /// No description provided for @module_configuration_item_pressing_open_hours_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage the dry cleaners\' hours of operation.'**
  String get module_configuration_item_pressing_open_hours_subtitle;

  /// No description provided for @module_configuration_item_pressing_configured_services_title.
  ///
  /// In en, this message translates to:
  /// **'Configured Services'**
  String get module_configuration_item_pressing_configured_services_title;

  /// No description provided for @module_configuration_item_pressing_configured_services_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Number of services offered by dry cleaners.'**
  String get module_configuration_item_pressing_configured_services_subtitle;

  /// No description provided for @tooltip_add.
  ///
  /// In en, this message translates to:
  /// **'Clic here to Add '**
  String get tooltip_add;

  /// No description provided for @tooltip_all.
  ///
  /// In en, this message translates to:
  /// **'Clic here to see All'**
  String get tooltip_all;

  /// No description provided for @notification_title.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notification_title;

  /// No description provided for @home_title.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home_title;

  /// No description provided for @movegui_title.
  ///
  /// In en, this message translates to:
  /// **'Movegui'**
  String get movegui_title;

  /// No description provided for @command_title.
  ///
  /// In en, this message translates to:
  /// **'Command'**
  String get command_title;

  /// No description provided for @delivery_title.
  ///
  /// In en, this message translates to:
  /// **'Delivey'**
  String get delivery_title;

  /// No description provided for @courier_title.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get courier_title;

  /// No description provided for @my_orders_title.
  ///
  /// In en, this message translates to:
  /// **'Mes Commandes'**
  String get my_orders_title;

  /// No description provided for @my_deliveries_title.
  ///
  /// In en, this message translates to:
  /// **'Mes Livraisons'**
  String get my_deliveries_title;

  /// No description provided for @profile_title.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile_title;

  /// No description provided for @my_profile_title.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get my_profile_title;

  /// No description provided for @navigation_menu_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Navigation Menu'**
  String get navigation_menu_tooltip;

  /// No description provided for @login_title.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login_title;

  /// No description provided for @register_title.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get register_title;

  /// No description provided for @forget_password_title.
  ///
  /// In en, this message translates to:
  /// **'Forgetten Password'**
  String get forget_password_title;

  /// No description provided for @dashbord_title.
  ///
  /// In en, this message translates to:
  /// **'Panneau de Configuration'**
  String get dashbord_title;

  /// No description provided for @register_admin_title.
  ///
  /// In en, this message translates to:
  /// **'Admin Registration'**
  String get register_admin_title;

  /// No description provided for @register_employe_title.
  ///
  /// In en, this message translates to:
  /// **'Employee Registration'**
  String get register_employe_title;

  /// No description provided for @register_manager_title.
  ///
  /// In en, this message translates to:
  /// **'Manager Registration'**
  String get register_manager_title;

  /// No description provided for @register_driver_title.
  ///
  /// In en, this message translates to:
  /// **'Deliver Registration'**
  String get register_driver_title;

  /// No description provided for @address_office_title.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get address_office_title;

  /// No description provided for @address_neighbor_title.
  ///
  /// In en, this message translates to:
  /// **'Neighbord'**
  String get address_neighbor_title;

  /// No description provided for @address_home_title.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get address_home_title;

  /// No description provided for @address_other_title.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get address_other_title;

  /// No description provided for @address_default_title.
  ///
  /// In en, this message translates to:
  /// **'By default'**
  String get address_default_title;

  /// No description provided for @dashboard_menu_overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get dashboard_menu_overview;

  /// No description provided for @dashboard_menu_marketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get dashboard_menu_marketplace;

  /// No description provided for @dashboard_menu_establishments.
  ///
  /// In en, this message translates to:
  /// **'Establishments'**
  String get dashboard_menu_establishments;

  /// No description provided for @dashboard_menu_all_establishments.
  ///
  /// In en, this message translates to:
  /// **'All establishments'**
  String get dashboard_menu_all_establishments;

  /// No description provided for @dashboard_menu_pressings.
  ///
  /// In en, this message translates to:
  /// **'Dry cleaners'**
  String get dashboard_menu_pressings;

  /// No description provided for @dashboard_menu_all_pressings.
  ///
  /// In en, this message translates to:
  /// **'All dry cleaners'**
  String get dashboard_menu_all_pressings;

  /// No description provided for @dashboard_menu_add_pressing.
  ///
  /// In en, this message translates to:
  /// **'Add a dry cleaner'**
  String get dashboard_menu_add_pressing;

  /// No description provided for @dashboard_menu_service_types.
  ///
  /// In en, this message translates to:
  /// **'Service types'**
  String get dashboard_menu_service_types;

  /// No description provided for @dashboard_menu_orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get dashboard_menu_orders;

  /// No description provided for @dashboard_menu_pharmacies.
  ///
  /// In en, this message translates to:
  /// **'Pharmacies'**
  String get dashboard_menu_pharmacies;

  /// No description provided for @dashboard_menu_stores.
  ///
  /// In en, this message translates to:
  /// **'Stores'**
  String get dashboard_menu_stores;

  /// No description provided for @dashboard_menu_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dashboard_menu_pending;

  /// No description provided for @dashboard_menu_suspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get dashboard_menu_suspended;

  /// No description provided for @dashboard_menu_users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get dashboard_menu_users;

  /// No description provided for @dashboard_menu_all_users.
  ///
  /// In en, this message translates to:
  /// **'All users'**
  String get dashboard_menu_all_users;

  /// No description provided for @dashboard_menu_customers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get dashboard_menu_customers;

  /// No description provided for @dashboard_menu_owners.
  ///
  /// In en, this message translates to:
  /// **'Owners'**
  String get dashboard_menu_owners;

  /// No description provided for @dashboard_menu_employees.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get dashboard_menu_employees;

  /// No description provided for @dashboard_menu_couriers.
  ///
  /// In en, this message translates to:
  /// **'Couriers'**
  String get dashboard_menu_couriers;

  /// No description provided for @dashboard_menu_blocked_users.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get dashboard_menu_blocked_users;

  /// No description provided for @dashboard_menu_all_orders.
  ///
  /// In en, this message translates to:
  /// **'All orders'**
  String get dashboard_menu_all_orders;

  /// No description provided for @dashboard_menu_new_orders.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get dashboard_menu_new_orders;

  /// No description provided for @dashboard_menu_in_progress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get dashboard_menu_in_progress;

  /// No description provided for @dashboard_menu_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get dashboard_menu_completed;

  /// No description provided for @dashboard_menu_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get dashboard_menu_cancelled;

  /// No description provided for @dashboard_menu_disputes.
  ///
  /// In en, this message translates to:
  /// **'Disputes'**
  String get dashboard_menu_disputes;

  /// No description provided for @dashboard_menu_delivery_logistics.
  ///
  /// In en, this message translates to:
  /// **'Delivery & logistics'**
  String get dashboard_menu_delivery_logistics;

  /// No description provided for @dashboard_menu_missions.
  ///
  /// In en, this message translates to:
  /// **'Missions'**
  String get dashboard_menu_missions;

  /// No description provided for @dashboard_menu_active_deliveries.
  ///
  /// In en, this message translates to:
  /// **'Active deliveries'**
  String get dashboard_menu_active_deliveries;

  /// No description provided for @dashboard_menu_delivery_zones.
  ///
  /// In en, this message translates to:
  /// **'Delivery zones'**
  String get dashboard_menu_delivery_zones;

  /// No description provided for @dashboard_menu_business_management.
  ///
  /// In en, this message translates to:
  /// **'Business management'**
  String get dashboard_menu_business_management;

  /// No description provided for @dashboard_menu_finances.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get dashboard_menu_finances;

  /// No description provided for @dashboard_menu_financial_overview.
  ///
  /// In en, this message translates to:
  /// **'Financial overview'**
  String get dashboard_menu_financial_overview;

  /// No description provided for @dashboard_menu_transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get dashboard_menu_transactions;

  /// No description provided for @dashboard_menu_payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get dashboard_menu_payments;

  /// No description provided for @dashboard_menu_commissions.
  ///
  /// In en, this message translates to:
  /// **'Commissions'**
  String get dashboard_menu_commissions;

  /// No description provided for @dashboard_menu_refunds.
  ///
  /// In en, this message translates to:
  /// **'Refunds'**
  String get dashboard_menu_refunds;

  /// No description provided for @dashboard_menu_subscriptions_billing.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions & billing'**
  String get dashboard_menu_subscriptions_billing;

  /// No description provided for @dashboard_menu_general_overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get dashboard_menu_general_overview;

  /// No description provided for @dashboard_menu_offers.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get dashboard_menu_offers;

  /// No description provided for @dashboard_menu_active_subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Active subscriptions'**
  String get dashboard_menu_active_subscriptions;

  /// No description provided for @dashboard_menu_expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get dashboard_menu_expired;

  /// No description provided for @dashboard_menu_invoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get dashboard_menu_invoices;

  /// No description provided for @dashboard_menu_catalog_categories.
  ///
  /// In en, this message translates to:
  /// **'Catalog & categories'**
  String get dashboard_menu_catalog_categories;

  /// No description provided for @dashboard_menu_business_types.
  ///
  /// In en, this message translates to:
  /// **'Business types'**
  String get dashboard_menu_business_types;

  /// No description provided for @dashboard_menu_categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get dashboard_menu_categories;

  /// No description provided for @dashboard_menu_services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get dashboard_menu_services;

  /// No description provided for @dashboard_menu_product_categories.
  ///
  /// In en, this message translates to:
  /// **'Product categories'**
  String get dashboard_menu_product_categories;

  /// No description provided for @dashboard_menu_products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get dashboard_menu_products;

  /// No description provided for @dashboard_menu_promotions_loyalty.
  ///
  /// In en, this message translates to:
  /// **'Promotions & loyalty'**
  String get dashboard_menu_promotions_loyalty;

  /// No description provided for @dashboard_menu_promo_codes.
  ///
  /// In en, this message translates to:
  /// **'Promo codes'**
  String get dashboard_menu_promo_codes;

  /// No description provided for @dashboard_menu_campaigns.
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get dashboard_menu_campaigns;

  /// No description provided for @dashboard_menu_loyalty_program.
  ///
  /// In en, this message translates to:
  /// **'Loyalty program'**
  String get dashboard_menu_loyalty_program;

  /// No description provided for @dashboard_menu_steering.
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get dashboard_menu_steering;

  /// No description provided for @dashboard_menu_analytics_reports.
  ///
  /// In en, this message translates to:
  /// **'Analytics & reports'**
  String get dashboard_menu_analytics_reports;

  /// No description provided for @dashboard_menu_geographic_areas.
  ///
  /// In en, this message translates to:
  /// **'Geographic areas'**
  String get dashboard_menu_geographic_areas;

  /// No description provided for @dashboard_menu_support_claims.
  ///
  /// In en, this message translates to:
  /// **'Support & claims'**
  String get dashboard_menu_support_claims;

  /// No description provided for @dashboard_menu_tickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get dashboard_menu_tickets;

  /// No description provided for @dashboard_menu_claims.
  ///
  /// In en, this message translates to:
  /// **'Claims'**
  String get dashboard_menu_claims;

  /// No description provided for @dashboard_menu_refund_requests.
  ///
  /// In en, this message translates to:
  /// **'Refund requests'**
  String get dashboard_menu_refund_requests;

  /// No description provided for @dashboard_menu_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get dashboard_menu_notifications;

  /// No description provided for @dashboard_menu_send_notification.
  ///
  /// In en, this message translates to:
  /// **'Send a notification'**
  String get dashboard_menu_send_notification;

  /// No description provided for @dashboard_menu_templates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get dashboard_menu_templates;

  /// No description provided for @dashboard_menu_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get dashboard_menu_history;

  /// No description provided for @dashboard_menu_administration.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get dashboard_menu_administration;

  /// No description provided for @dashboard_menu_administrators.
  ///
  /// In en, this message translates to:
  /// **'Administrators'**
  String get dashboard_menu_administrators;

  /// No description provided for @dashboard_menu_roles_permissions.
  ///
  /// In en, this message translates to:
  /// **'Roles & permissions'**
  String get dashboard_menu_roles_permissions;

  /// No description provided for @dashboard_menu_activity_log.
  ///
  /// In en, this message translates to:
  /// **'Activity log'**
  String get dashboard_menu_activity_log;

  /// No description provided for @dashboard_menu_platform_settings.
  ///
  /// In en, this message translates to:
  /// **'Platform settings'**
  String get dashboard_menu_platform_settings;

  /// No description provided for @label_login_forget_password.
  ///
  /// In en, this message translates to:
  /// **'Forgotten your password?'**
  String get label_login_forget_password;

  /// No description provided for @label_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get label_login;

  /// No description provided for @label_login_web.
  ///
  /// In en, this message translates to:
  /// **'SignIn'**
  String get label_login_web;

  /// No description provided for @label_login_connect_using.
  ///
  /// In en, this message translates to:
  /// **'Or connect using'**
  String get label_login_connect_using;

  /// No description provided for @label_login_invite.
  ///
  /// In en, this message translates to:
  /// **'Invité ?'**
  String get label_login_invite;

  /// No description provided for @label_login_new_user.
  ///
  /// In en, this message translates to:
  /// **'Nouveau ?'**
  String get label_login_new_user;

  /// No description provided for @label_registration.
  ///
  /// In en, this message translates to:
  /// **'Sign-up'**
  String get label_registration;

  /// No description provided for @label_enter_your_code.
  ///
  /// In en, this message translates to:
  /// **'Enter your Code:'**
  String get label_enter_your_code;

  /// No description provided for @label_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get label_name;

  /// No description provided for @lable_username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get lable_username;

  /// No description provided for @label_adress.
  ///
  /// In en, this message translates to:
  /// **'Adress'**
  String get label_adress;

  /// No description provided for @label_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get label_email;

  /// No description provided for @label_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get label_phone;

  /// No description provided for @label_role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get label_role;

  /// No description provided for @label_firstname.
  ///
  /// In en, this message translates to:
  /// **'Firstname'**
  String get label_firstname;

  /// No description provided for @label_lastname.
  ///
  /// In en, this message translates to:
  /// **'Lastname'**
  String get label_lastname;

  /// No description provided for @label_district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get label_district;

  /// No description provided for @label_municipality.
  ///
  /// In en, this message translates to:
  /// **'Municipality'**
  String get label_municipality;

  /// No description provided for @label_locality.
  ///
  /// In en, this message translates to:
  /// **'Locality'**
  String get label_locality;

  /// No description provided for @label_birthdate.
  ///
  /// In en, this message translates to:
  /// **'Birthdate'**
  String get label_birthdate;

  /// No description provided for @exception_login_message.
  ///
  /// In en, this message translates to:
  /// **'The Supplied User credential is incorrect, Please check your email address and password'**
  String get exception_login_message;

  /// No description provided for @tooltip_sign_in_with_google.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get tooltip_sign_in_with_google;

  /// No description provided for @tooltip_sign_in_with_facebook.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Facebook'**
  String get tooltip_sign_in_with_facebook;

  /// No description provided for @tooltip_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Clic here to Connect'**
  String get tooltip_sign_in;

  /// No description provided for @tooltip_forget_password.
  ///
  /// In en, this message translates to:
  /// **'Click here to reset password :)'**
  String get tooltip_forget_password;

  /// No description provided for @tooltip_registration.
  ///
  /// In en, this message translates to:
  /// **'Cliquez ici pour vous enregistrer :)'**
  String get tooltip_registration;

  /// No description provided for @tooltip_btn_send.
  ///
  /// In en, this message translates to:
  /// **'Click here to submit your code'**
  String get tooltip_btn_send;

  /// No description provided for @tooltip_btn_add_contact.
  ///
  /// In en, this message translates to:
  /// **'Add a new Contact'**
  String get tooltip_btn_add_contact;

  /// No description provided for @tooltip_btn_add_pressing_service.
  ///
  /// In en, this message translates to:
  /// **'Ajouter new Service'**
  String get tooltip_btn_add_pressing_service;

  /// No description provided for @tooltip_search_pressing_service.
  ///
  /// In en, this message translates to:
  /// **'Search for a service'**
  String get tooltip_search_pressing_service;

  /// No description provided for @tooltip_all_pressing_services_types.
  ///
  /// In en, this message translates to:
  /// **'View all service types'**
  String get tooltip_all_pressing_services_types;

  /// No description provided for @tooltip_btn_update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get tooltip_btn_update;

  /// No description provided for @tooltip_more_actions.
  ///
  /// In en, this message translates to:
  /// **'More Actions'**
  String get tooltip_more_actions;

  /// No description provided for @tooltip_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get tooltip_delete;

  /// No description provided for @tooltip_btn_menu_colapse_yes.
  ///
  /// In en, this message translates to:
  /// **'Développer le menu'**
  String get tooltip_btn_menu_colapse_yes;

  /// No description provided for @tooltip_btn_menu_colapse_no.
  ///
  /// In en, this message translates to:
  /// **'Réduire le menu'**
  String get tooltip_btn_menu_colapse_no;

  /// No description provided for @profile_menu_invite_people.
  ///
  /// In en, this message translates to:
  /// **'Invite a Friend'**
  String get profile_menu_invite_people;

  /// No description provided for @profile_menu_orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get profile_menu_orders;

  /// No description provided for @profile_menu_message.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get profile_menu_message;

  /// No description provided for @profile_menu_important.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get profile_menu_important;

  /// No description provided for @profile_menu_devices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get profile_menu_devices;

  /// No description provided for @profile_menu_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profile_menu_account;

  /// No description provided for @profile_menu_confidentiality.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profile_menu_confidentiality;

  /// No description provided for @profile_menu_discussions.
  ///
  /// In en, this message translates to:
  /// **'Discussions'**
  String get profile_menu_discussions;

  /// No description provided for @profile_menu_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get profile_menu_delete_account;

  /// No description provided for @profile_menu_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get profile_menu_logout;

  /// No description provided for @profile_menu_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get profile_menu_login;

  /// No description provided for @menu_principal.
  ///
  /// In en, this message translates to:
  /// **'Principal Menu'**
  String get menu_principal;

  /// No description provided for @menu_preferency.
  ///
  /// In en, this message translates to:
  /// **'Preferencies'**
  String get menu_preferency;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Ajouter'**
  String get add;

  /// No description provided for @add_all.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get add_all;

  /// No description provided for @deactif.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactif;

  /// No description provided for @actif.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get actif;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @incomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get incomplete;

  /// No description provided for @menu_main.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get menu_main;

  /// No description provided for @menu_store_type.
  ///
  /// In en, this message translates to:
  /// **'Store Types'**
  String get menu_store_type;

  /// No description provided for @menu_store_categories.
  ///
  /// In en, this message translates to:
  /// **'Store Categories'**
  String get menu_store_categories;

  /// No description provided for @menu_restaurant_type.
  ///
  /// In en, this message translates to:
  /// **'Restaurant Type'**
  String get menu_restaurant_type;

  /// No description provided for @menu_menu.
  ///
  /// In en, this message translates to:
  /// **'Menus'**
  String get menu_menu;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @last_orders.
  ///
  /// In en, this message translates to:
  /// **'Last Orders'**
  String get last_orders;

  /// No description provided for @last_orders_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Last orders list'**
  String get last_orders_subtitle;

  /// No description provided for @last_empty_orders_title.
  ///
  /// In en, this message translates to:
  /// **'No Recent Orders'**
  String get last_empty_orders_title;

  /// No description provided for @last_empty_orders_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Orders will be shown here'**
  String get last_empty_orders_subtitle;

  /// No description provided for @message_movegui_title.
  ///
  /// In en, this message translates to:
  /// **'<p>Welcome on Movegui</p>'**
  String get message_movegui_title;

  /// No description provided for @message_movegui_link.
  ///
  /// In en, this message translates to:
  /// **'Create a Password'**
  String get message_movegui_link;

  /// No description provided for @message_movegui.
  ///
  /// In en, this message translates to:
  /// **'Tahnks for trusting the MoveGui Team'**
  String get message_movegui;

  /// No description provided for @dashbord_movegui_title.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashbord_movegui_title;

  /// No description provided for @dashbord_movegui_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Overview of orders, revenue and users'**
  String get dashbord_movegui_sub_title;

  /// No description provided for @dashbord_orders_state_title.
  ///
  /// In en, this message translates to:
  /// **'Order Status'**
  String get dashbord_orders_state_title;

  /// No description provided for @dashbord_orders_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dashbord_orders_pending;

  /// No description provided for @dashbord_orders_preparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get dashbord_orders_preparing;

  /// No description provided for @dashbord_orders_delivering.
  ///
  /// In en, this message translates to:
  /// **'Delivering'**
  String get dashbord_orders_delivering;

  /// No description provided for @dashbord_orders_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get dashbord_orders_completed;

  /// No description provided for @dashbord_orders_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get dashbord_orders_cancelled;

  /// No description provided for @dashbord_orders_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get dashbord_orders_total;

  /// No description provided for @dashboard_services_title.
  ///
  /// In en, this message translates to:
  /// **'Our Services'**
  String get dashboard_services_title;

  /// No description provided for @read_all.
  ///
  /// In en, this message translates to:
  /// **'Read All'**
  String get read_all;

  /// No description provided for @shopping_cart_title.
  ///
  /// In en, this message translates to:
  /// **'Shopping Cart'**
  String get shopping_cart_title;

  /// No description provided for @language_title.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language_title;

  /// No description provided for @help_title.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help_title;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @standard_address.
  ///
  /// In en, this message translates to:
  /// **'Standard Address'**
  String get standard_address;

  /// No description provided for @add_new_adress_title.
  ///
  /// In en, this message translates to:
  /// **'Add new Address'**
  String get add_new_adress_title;

  /// No description provided for @max_adress_title.
  ///
  /// In en, this message translates to:
  /// **'Maximum Adresses'**
  String get max_adress_title;

  /// No description provided for @max_adress_message.
  ///
  /// In en, this message translates to:
  /// **'The maximum number of addresses is 5 per user. Please delete any others.'**
  String get max_adress_message;

  /// No description provided for @current_position.
  ///
  /// In en, this message translates to:
  /// **'Current Position'**
  String get current_position;

  /// No description provided for @my_position.
  ///
  /// In en, this message translates to:
  /// **'My Position'**
  String get my_position;

  /// No description provided for @owner_add_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Owners Informations'**
  String get owner_add_dashboard_title;

  /// No description provided for @owner_add_dashboard_sub_title.
  ///
  /// In en, this message translates to:
  /// **'Add the Owners informations details'**
  String get owner_add_dashboard_sub_title;

  /// No description provided for @add_slot_title.
  ///
  /// In en, this message translates to:
  /// **'Add a time slot'**
  String get add_slot_title;

  /// No description provided for @static_module_item_pressing_title.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaners'**
  String get static_module_item_pressing_title;

  /// No description provided for @static_module_item_pressing_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Total Dry Cleaners'**
  String get static_module_item_pressing_subtitle;

  /// No description provided for @static_module_item_pressing_actifs_title.
  ///
  /// In en, this message translates to:
  /// **'Actives'**
  String get static_module_item_pressing_actifs_title;

  /// No description provided for @static_module_item_pressing_actifs_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Actives dry Cleaners'**
  String get static_module_item_pressing_actifs_subtitle;

  /// No description provided for @static_module_item_pressing_inactifs_title.
  ///
  /// In en, this message translates to:
  /// **'Inactives'**
  String get static_module_item_pressing_inactifs_title;

  /// No description provided for @static_module_item_pressing_inactifs_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Inactives Dry Cleaners'**
  String get static_module_item_pressing_inactifs_subtitle;

  /// No description provided for @static_module_item_pressing_configured_services_title.
  ///
  /// In en, this message translates to:
  /// **'Configured Services'**
  String get static_module_item_pressing_configured_services_title;

  /// No description provided for @static_module_item_pressing_configured_services_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Total of services'**
  String get static_module_item_pressing_configured_services_subtitle;

  /// No description provided for @static_module_item_pressing_incomplete_open_hours_title.
  ///
  /// In en, this message translates to:
  /// **'Incomplete Open hours'**
  String get static_module_item_pressing_incomplete_open_hours_title;

  /// No description provided for @static_module_item_pressing_incomplete_open_hours_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaners to complete'**
  String get static_module_item_pressing_incomplete_open_hours_subtitle;

  /// No description provided for @static_module_item_pressing_services_types_title.
  ///
  /// In en, this message translates to:
  /// **'Services Types'**
  String get static_module_item_pressing_services_types_title;

  /// No description provided for @static_module_item_pressing_services_types_subtitle.
  ///
  /// In en, this message translates to:
  /// **' Total Services Types'**
  String get static_module_item_pressing_services_types_subtitle;

  /// No description provided for @static_module_item_pressing_services_types_actifs_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Active Services Types'**
  String get static_module_item_pressing_services_types_actifs_subtitle;

  /// No description provided for @static_module_item_pressing_services_types_inactifs_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Inactive Services Types'**
  String get static_module_item_pressing_services_types_inactifs_subtitle;

  /// No description provided for @static_module_item_pressing_owners_title.
  ///
  /// In en, this message translates to:
  /// **'Owners'**
  String get static_module_item_pressing_owners_title;

  /// No description provided for @static_module_item_pressing_owners_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Owners in total'**
  String get static_module_item_pressing_owners_subtitle;

  /// No description provided for @static_module_item_pressing_managers_title.
  ///
  /// In en, this message translates to:
  /// **'Managers'**
  String get static_module_item_pressing_managers_title;

  /// No description provided for @static_module_item_pressing_managers_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manager in total'**
  String get static_module_item_pressing_managers_subtitle;

  /// No description provided for @static_module_item_pressing_employes_title.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get static_module_item_pressing_employes_title;

  /// No description provided for @static_module_item_pressing_employes_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Employees in total'**
  String get static_module_item_pressing_employes_subtitle;

  /// No description provided for @static_module_item_pressing_total_services_title.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get static_module_item_pressing_total_services_title;

  /// No description provided for @static_module_item_pressing_total_services_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Registed Services'**
  String get static_module_item_pressing_total_services_subtitle;

  /// No description provided for @static_module_item_pressing_services_actifs_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Services in total'**
  String get static_module_item_pressing_services_actifs_subtitle;

  /// No description provided for @static_module_item_pressing_services_inactifs_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Services in total'**
  String get static_module_item_pressing_services_inactifs_subtitle;

  /// No description provided for @image_chose_image_text.
  ///
  /// In en, this message translates to:
  /// **'Choose an Image'**
  String get image_chose_image_text;

  /// No description provided for @image_change_image_text.
  ///
  /// In en, this message translates to:
  /// **'Change an Image'**
  String get image_change_image_text;

  /// No description provided for @image_add_image_text.
  ///
  /// In en, this message translates to:
  /// **'Add an Image'**
  String get image_add_image_text;

  /// No description provided for @price_type_label.
  ///
  /// In en, this message translates to:
  /// **'Pricing type'**
  String get price_type_label;

  /// No description provided for @informations_title.
  ///
  /// In en, this message translates to:
  /// **'Informations'**
  String get informations_title;

  /// No description provided for @informations_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Dry Cleaners general Informations'**
  String get informations_subtitle;

  /// Recent added {establishmentName}
  ///
  /// In en, this message translates to:
  /// **'{establishmentName} was added succesfully'**
  String recent_activity_description_created(Object establishmentName);

  /// Recent modification {establishmentName}
  ///
  /// In en, this message translates to:
  /// **'{establishmentName} was updated succesfully'**
  String recent_activity_description_updated(Object establishmentName);

  /// No description provided for @recent_activity_title.
  ///
  /// In en, this message translates to:
  /// **'Recent Activities'**
  String get recent_activity_title;

  /// No description provided for @dark_mode_title.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get dark_mode_title;

  /// No description provided for @today_title.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today_title;

  /// No description provided for @income_title.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income_title;

  /// No description provided for @income_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Revenues generated by orders'**
  String get income_subtitle;

  /// No description provided for @activities_title.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get activities_title;

  /// No description provided for @last_7_days.
  ///
  /// In en, this message translates to:
  /// **'7 last days'**
  String get last_7_days;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yestaerday'**
  String get yesterday;

  /// No description provided for @last_30_days.
  ///
  /// In en, this message translates to:
  /// **'30 last days'**
  String get last_30_days;

  /// No description provided for @last_90_days.
  ///
  /// In en, this message translates to:
  /// **'90 last days'**
  String get last_90_days;

  /// No description provided for @period_title.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get period_title;

  /// No description provided for @order_evolution_title.
  ///
  /// In en, this message translates to:
  /// **'Order Evolution'**
  String get order_evolution_title;

  /// No description provided for @order_id.
  ///
  /// In en, this message translates to:
  /// **'Order Id'**
  String get order_id;

  /// No description provided for @oneDay.
  ///
  /// In en, this message translates to:
  /// **'1J'**
  String get oneDay;

  /// No description provided for @oneWeek.
  ///
  /// In en, this message translates to:
  /// **'1S'**
  String get oneWeek;

  /// No description provided for @oneMonth.
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get oneMonth;

  /// No description provided for @sixMonths.
  ///
  /// In en, this message translates to:
  /// **'6M'**
  String get sixMonths;

  /// No description provided for @oneYear.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get oneYear;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'MAX'**
  String get max;

  /// No description provided for @no_order_title.
  ///
  /// In en, this message translates to:
  /// **'No Order'**
  String get no_order_title;

  /// No description provided for @no_order_subtitle.
  ///
  /// In en, this message translates to:
  /// **'No Order to show'**
  String get no_order_subtitle;

  /// No description provided for @day_monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get day_monday;

  /// No description provided for @day_tuessday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get day_tuessday;

  /// No description provided for @day_wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get day_wednesday;

  /// No description provided for @day_thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get day_thursday;

  /// No description provided for @day_friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get day_friday;

  /// No description provided for @day_saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get day_saturday;

  /// No description provided for @day_sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get day_sunday;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @establishment.
  ///
  /// In en, this message translates to:
  /// **'Establishment'**
  String get establishment;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amont'**
  String get amount;

  /// No description provided for @see_all.
  ///
  /// In en, this message translates to:
  /// **'See All →'**
  String get see_all;

  /// No description provided for @image_size_text.
  ///
  /// In en, this message translates to:
  /// **'\'JPG ou PNG, until 5 Mo\''**
  String get image_size_text;

  /// No description provided for @select_text.
  ///
  /// In en, this message translates to:
  /// **'Clic here to Select'**
  String get select_text;

  /// No description provided for @adress_type_title.
  ///
  /// In en, this message translates to:
  /// **'Adress Type'**
  String get adress_type_title;

  /// No description provided for @all_f.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all_f;

  /// No description provided for @all_m.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all_m;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @no_authorization_title.
  ///
  /// In en, this message translates to:
  /// **'Access Denied'**
  String get no_authorization_title;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
