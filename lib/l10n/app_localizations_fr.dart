// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get service_active_title => 'Service actif';

  @override
  String get status_actif => 'Actif';

  @override
  String get status_inactif => 'Inactif';

  @override
  String get service_deactive_title => 'Service desactivé';

  @override
  String get service_active_descrip =>
      'Le service sera visible et disponible à la commande.';

  @override
  String get service_deactive_descrip =>
      'Le service ne sera pas visible et non disponible à la commande.';

  @override
  String get delete_pressing_service_title => 'Supprimer Service';

  @override
  String get delete_pressing_service_question =>
      'Voulez-vous vraiment supprimer ce service ?';

  @override
  String get delete_pressing_title => 'Supprimer Pressing';

  @override
  String get delete_pressing_question =>
      'Voulez-vous vraiment supprimer ce Pressing ?';

  @override
  String get commune_title => 'Commune';

  @override
  String get gender_masculin => 'Homme';

  @override
  String get gender_female => 'Femme';

  @override
  String get open_hours_title => 'Horaires d\'ouverture';

  @override
  String get open_hours_sub_title =>
      'Définir les jours et heures pendant lesquels le pressing accepte les commandes.';

  @override
  String open_hours_open_title(Object category) {
    return 'Le $category est ouvert ce jour';
  }

  @override
  String open_hours_close_title(Object category) {
    return 'Le $category est fermé ce jour';
  }

  @override
  String get store_services_title => 'Services';

  @override
  String get is_loding_text => 'Chargement...';

  @override
  String get admin_bar_title => 'Configuration Admin';

  @override
  String get admin_add_bar_title => 'Ajouter Admin';

  @override
  String get admin_all_bar_title => 'Tous les Admins';

  @override
  String get admin_add_dashboard_title => 'Informations Administrateur';

  @override
  String get admin_add_dashboard_sub_title =>
      'Ajouter les détails des Administrateurs';

  @override
  String get employe_bar_title => 'Configuration Employé';

  @override
  String get employe_add_bar_title => 'Ajouter Employé';

  @override
  String get employe_all_bar_title => 'Tous les Employés';

  @override
  String get employe_all_bar_subtitle => 'Liste des employés et leurs rôles';

  @override
  String get employe_status_actf => 'Actif';

  @override
  String get employe_status_non_actf => 'Inactif';

  @override
  String get employe_add_dashboard_title => 'Informations Employé';

  @override
  String get employe_add_dashboard_sub_title =>
      'Ajouter les détails des Employers';

  @override
  String get manager_bar_title => 'Configuration Manager';

  @override
  String get manager_add_bar_title => 'Ajouter Manager';

  @override
  String get manager_all_bar_title => 'Tous les Managers';

  @override
  String get manager_status_actf => 'Actif';

  @override
  String get manager_status_non_actf => 'Inactif';

  @override
  String get manager_add_dashboard_title => 'Informations Manager';

  @override
  String get manager_add_dashboard_sub_title =>
      'Ajouter les détails des Managers';

  @override
  String get driver_bar_title => 'Configuration Livreur';

  @override
  String get driver_add_bar_title => 'Ajouter Livreur';

  @override
  String get driver_all_bar_title => 'Tous les Livreurs';

  @override
  String get driver_status_actf => 'Actif';

  @override
  String get driver_status_non_actf => 'Inactif';

  @override
  String get pressing_bar_title => 'Configuration Pressing';

  @override
  String get pressing_service_washing => 'Lavage';

  @override
  String get pressing_service_dry_cleaning => 'Nettoyage à sec';

  @override
  String get pressing_service_ironing => 'Repassage';

  @override
  String get pressing_service_laundry => 'Blanchisserie';

  @override
  String get pressing_service_folding => 'Pliage';

  @override
  String get pressing_service_stain_removal => 'Détachage';

  @override
  String get pressing_service_service_express => 'Service express';

  @override
  String get pressing_service_home_laundry => 'Nettoyage du linge de maison';

  @override
  String get pressing_service_work_clothing =>
      'Entretien des vêtements professionnels';

  @override
  String get pressing_service_delicate_fabrics =>
      'Traitement des textiles délicats';

  @override
  String get pressing_service_washing_descrip =>
      'Nettoyage des vêtements à l’eau';

  @override
  String get pressing_service_dry_cleaning_descrip =>
      'Nettoyage spécial pour tissus délicats';

  @override
  String get pressing_service_ironing_descrip =>
      ' Enlever les plis avec un fer ou une presse';

  @override
  String get pressing_service_laundry_descrip =>
      'Service complet de lavage et séchage';

  @override
  String get pressing_service_folding_descrip =>
      ' Vêtements pliés après lavage';

  @override
  String get pressing_service_stain_removal_descrip => 'Enlèvement des taches';

  @override
  String get pressing_service_service_express_descrip =>
      'Nettoyage rapide le jour même';

  @override
  String get pressing_service_home_laundry_descrip =>
      'Draps, Couvertures, Rideaux, etc...';

  @override
  String get pressing_service_work_clothing_descrip =>
      'Uniformes, Costumes, Vêtements de travail';

  @override
  String get pressing_service_delicate_fabrics_descrip =>
      'Soie, Laine, Cuir, Robes de soirée, etc...';

  @override
  String get pressing_service_labelText => 'Produit';

  @override
  String get pressing_service_hinterText => 'Nom du Produit';

  @override
  String get pressing_service_price_labelText => 'Prix';

  @override
  String get pressing_service_price_hinterText => 'Prix du produit';

  @override
  String get pressing_service_price_min_labelText => 'Prix Minimum';

  @override
  String get pressing_service_price_min_hinterText => 'Prix Minimum du produit';

  @override
  String get pressing_service_price_max_labelText => 'Prix Maximum';

  @override
  String get pressing_service_price_max_hinterText => 'Prix Maximum du produit';

  @override
  String get pressing_service_type_labelText => 'Type de Service';

  @override
  String get pressing_services_types_title => 'Types de Services';

  @override
  String get pressing_services_types_subtitle =>
      'Définissez les catégories de services disponibles';

  @override
  String get pressing_services_types_all_title => 'Tous les Types de services';

  @override
  String get pressing_services_types_all_descrip =>
      'Tous les Types de services ';

  @override
  String get pressing_service_empty_title => 'Aucun service trouvé';

  @override
  String get pressing_service_empty_subtitle =>
      'Créez un service ou modifiez vos critères de recherche.';

  @override
  String get pressing_problem_hours_non_configured => 'Horaires non configurés';

  @override
  String get pressing_problem_service_non_configured =>
      'Aucun service configuré ou Actif';

  @override
  String get pressing_proble_staff_employe => 'Aucun employé assigné';

  @override
  String get pressing_proble_staff_manager => 'Aucun Manager assigné';

  @override
  String get pressing_proble_staff_owner => 'Aucun Propriétaire assigné';

  @override
  String get pressing_problem_incomplete_infos =>
      'Informations du pressing incomplètes';

  @override
  String get pressing_incomplete_no_problem_subtitle =>
      'Toutes les configurations sont complètes';

  @override
  String get pressing_service_configured => 'pressings configurés';

  @override
  String get tab_header_produit_title => 'Produit';

  @override
  String get tab_header_price_title => 'Prix';

  @override
  String get tab_header_invoicing_title => 'Facturation';

  @override
  String get tab_header_duration_title => 'Délai';

  @override
  String get tab_header_status_title => 'Statut';

  @override
  String get tab_header_actions => 'Actions';

  @override
  String get tab_header_name => 'Nom';

  @override
  String get tab_header_problem => 'Problème';

  @override
  String get pressing_service_search_hinterText => 'Rechercher un service';

  @override
  String get pressing_search_hinterText => 'Rechercher un pressing';

  @override
  String get pressing_service_type_search_hinterText =>
      'Rechercher un type service';

  @override
  String get pressing_service_estimated_duration_labelText =>
      'Durée de traitement';

  @override
  String get pressing_service_estimated_duration_hinterText => 'Ex. 24h';

  @override
  String get pressing_service_tarification_title => 'Tarification';

  @override
  String get pressing_service_info_title => 'Service Information';

  @override
  String get pressing_services_pricing_type_title => 'Type de prix';

  @override
  String get pressig_details_title => 'Details Pressing';

  @override
  String get pressing_dashboard_title => 'Gestion des Pressings';

  @override
  String get pressing_dashboard_sub_title =>
      'Administration globale des pressings MoveGui';

  @override
  String get pressing_add_dashboard_title => 'Ajouter un pressing';

  @override
  String get pressing_add_dashboard_sub_title =>
      'Ajouter les détails de l\'entreprise, les coordonnées et les services.';

  @override
  String get pressing_all_dashboard_title => 'Liste des Pressing';

  @override
  String get pressing_all_dashboard_sub_title =>
      'Consultez et gérez les pressings enregistrés';

  @override
  String get pressing_services_dashboard_title => 'Services Pressing';

  @override
  String get pressing_services_dashboard_sub_title =>
      'Ajouter les services, prestations, categories et tarifs proposés par le pressing';

  @override
  String get pressing_service_add_dashboard_title => 'Ajouter un Service';

  @override
  String get pressing_service_add_dashboard_sub_title =>
      'Ajouter les services, prestations, categories et tarifs proposés par le pressing';

  @override
  String get pressing_service_type_add_dashboard_title =>
      'Ajouter un Type de Service';

  @override
  String get pressing_service_type_add_dashboard_sub_title =>
      'Ajouter les type de services proposés par votre pressing';

  @override
  String get pressing_hours_open_sub_text => 'Le pressing est ouvert ce jour';

  @override
  String get pressing_hours_close_sub_text => 'Le pressing est fermé ce jour';

  @override
  String get restaurant_add_bar_title => 'Ajouter un Restaurant';

  @override
  String get restaurant_all_bar_title => 'Tous les Restaurant';

  @override
  String get restaurant_bar_title => 'Configuration Restaurant';

  @override
  String store_add_bar_title(Object storeCategory) {
    return 'Ajouter un $storeCategory';
  }

  @override
  String store_all_bar_title(Object storeCategory) {
    return 'Tous les $storeCategory';
  }

  @override
  String store_bar_title(Object storeCategory) {
    return 'Configuration $storeCategory';
  }

  @override
  String store_adress_hinter_text(Object storeCategory) {
    return 'Veuillez saisir l\'adresse du $storeCategory';
  }

  @override
  String store_description_hinter_text(Object storeCategory) {
    return 'Veuillez saisir la description du $storeCategory';
  }

  @override
  String store_email_hinter_text(Object storeCategory) {
    return 'Veuillez saisir l\'email du $storeCategory';
  }

  @override
  String store_name_hinter_text(Object storeCategory) {
    return 'Veuillez saisir le nom du $storeCategory';
  }

  @override
  String store_name_label(Object storeCategory) {
    return 'Nom du $storeCategory';
  }

  @override
  String store_phone_hinter_text(Object storeCategory) {
    return 'Veuillez saisir le téléphone du $storeCategory';
  }

  @override
  String store_add_success_message(Object storeCategory) {
    return '$storeCategory ajouté avec succès';
  }

  @override
  String store_edit_success_message(Object storeCategory) {
    return '$storeCategory modifié avec succès';
  }

  @override
  String store_type(Object storeCategory) {
    return 'Type $storeCategory';
  }

  @override
  String get store_open => 'Ouvert';

  @override
  String get store_close => 'Fermé';

  @override
  String get store_opening => 'Ouverture';

  @override
  String get store_closure => 'Fermeture';

  @override
  String get store_information_title => 'Informations générales';

  @override
  String get store_information_subtitle => 'Nom, description et status';

  @override
  String get store_contact_title => 'Contact';

  @override
  String get store_contact_subtitle => 'email, telephone, fax etc..';

  @override
  String get store_adress_title => 'Adresse principale';

  @override
  String get store_adress_subtitle => 'Localisation et type d\'adresse';

  @override
  String get description_title => 'Description';

  @override
  String get description_hint_text => 'Veuillez saisir la Description';

  @override
  String get search_title => 'Rechercher';

  @override
  String get company_adresse_label => 'Adresse';

  @override
  String get company_label_phone => 'Téléphone';

  @override
  String get company_label_email => 'Email';

  @override
  String get success_send_message_title => 'Message envoyée';

  @override
  String get success_send_message_message => 'Merci pour votre message';

  @override
  String get success_registration_new_user =>
      'Votre Compte a été créer avec succes';

  @override
  String get success_login_message => 'Connexion réussie';

  @override
  String get success_login_reset_password => 'Lien envoyé avec Succes';

  @override
  String get login_forget_password_txt =>
      'Saisissez votre adresse e-mail et nous vous enverrons un lien pour réinitialiser votre mot de passe ';

  @override
  String get error_send_mail_title => 'Erreur d\'Authentification';

  @override
  String get error_send_mail_message =>
      'Vous devez être enregistrer pour utilisé cette fonctionnalité';

  @override
  String get error_input_hint_message => 'Veuillez entrer votre message.';

  @override
  String get error_firebase_initialisation =>
      'Erreur Initialisation FirebaseAuth ';

  @override
  String get error_login_message => 'Échec de la connexion';

  @override
  String get error_register_title => 'Erreur d\'enregistrement';

  @override
  String get error_register_with_phone_message =>
      'Echec d\'enregistrement de votre numéro de téléphone, Veuillez réessayer svp !';

  @override
  String get error_application => 'Il y a plus d\'un Super Admin';

  @override
  String get error_register_with_email_message =>
      'Echec d\'enregistrement de votre email, Veuillez réessayer svp !';

  @override
  String get error_authorization => 'Access Non Autorisé';

  @override
  String get error_occur => 'Une erreur s\'est produite';

  @override
  String get error_send_formular => 'Veuillez Remplir le formulaire svp';

  @override
  String get error_show_formular_title => 'Erreur Page';

  @override
  String get error_show_formular =>
      'Une Erreur s\'est produite lors du chargement de la page';

  @override
  String get error_no_user_connected_title => 'Erreur d\'Authentification';

  @override
  String get error_no_user_connected_message => 'Pas d\'utilisateur connecté';

  @override
  String get error_duree_invalide => 'Durée invalide';

  @override
  String get error_loading_orders => 'Impossible de charger les commandes';

  @override
  String get tooltip_duree_invalide => 'Veuillez saisir une durée';

  @override
  String get tooltip_dashboard_menu_overview =>
      'Vue d’ensemble du tableau de bord';

  @override
  String get tooltip_dashboard_menu_marketplace => 'Accéder à la marketplace';

  @override
  String get tooltip_dashboard_menu_establishments =>
      'Gérer les établissements';

  @override
  String get tooltip_dashboard_menu_all_establishments =>
      'Consulter tous les établissements';

  @override
  String get tooltip_dashboard_menu_pressings => 'Gérer les pressings';

  @override
  String get tooltip_dashboard_menu_all_pressings =>
      'Consulter tous les pressings';

  @override
  String get tooltip_dashboard_menu_add_pressing =>
      'Ajouter un nouveau pressing';

  @override
  String get tooltip_dashboard_menu_service_types =>
      'Gérer les types de services';

  @override
  String get label_login_facebook => 'Facebook';

  @override
  String get label_login_google => 'Google';

  @override
  String get btn_close_label => 'Fermer';

  @override
  String get btn_send_label => 'Envoyer';

  @override
  String get btn_register_label => 'Enregistrer';

  @override
  String get btn_cancel_label => 'Annuler';

  @override
  String get btn_add_contact => 'Ajouter un Contact';

  @override
  String get btn_add_adress => 'Ajouter une Adresse';

  @override
  String get btn_update_adress => 'Modifier l\'Adresse';

  @override
  String get btn_add_pressing_service => 'Ajouter un Service';

  @override
  String get btn_create => 'Créer';

  @override
  String get btn_add_pressing => 'Ajouter un Pressing';

  @override
  String get btn_add_admin => 'Ajouter un(e) Administrateur';

  @override
  String get btn_add_owner => 'Ajouter un(e) Propriétaire';

  @override
  String get btn_add_manager => 'Ajouter un(e) Manager';

  @override
  String get btn_add_employe => 'Ajouter un(e) Employé(e)';

  @override
  String get btn_all => 'Tout Afficher';

  @override
  String get btn_all_cleaners => 'Mes Pressing';

  @override
  String get btn_delete => 'Supprimer';

  @override
  String get btn_update => 'Modifier';

  @override
  String get btn_delete_adress => 'Supprimer l\'adresse';

  @override
  String get btn_delete_image => 'Supprimer l\'image';

  @override
  String get btn_delete_contact => 'Supprimer le contact';

  @override
  String get btn_back => 'Retour';

  @override
  String get btn_types_services => 'Types de Services';

  @override
  String get btn_yes => 'Oui';

  @override
  String get btn_no => 'Non';

  @override
  String get btn_configure => 'Configurer';

  @override
  String get btn_manage => 'Gérer';

  @override
  String get btn_see => 'Voir';

  @override
  String get btn_add_pressing_service_type => 'Ajouter un type';

  @override
  String get verify_otp => 'Envoyer Code';

  @override
  String get resend_code => 'Renvoyer Code';

  @override
  String get form_contact_title => 'Formulaire de Contact:';

  @override
  String get input_hint_first_name => 'Nom';

  @override
  String get input_hint_last_name => 'Prénom';

  @override
  String get input_hint_adress_email => 'Adresse Email';

  @override
  String get input_hint_message => 'Votre Message...';

  @override
  String get input_hint_adress => 'Adresse';

  @override
  String get input_hint_middle_name => 'Surnom';

  @override
  String get input_hint_quartier => 'Quartier';

  @override
  String get input_hint_longitude => 'Longitude';

  @override
  String get input_hint_latitude => 'Latitude';

  @override
  String get input_hint_phone => 'Téléphone';

  @override
  String get input_hint_password => 'Mot de passe';

  @override
  String get input_hint_confirm_password => 'Confirmer le mot de passe';

  @override
  String get input_hint_pressing_name => 'Nom du Pressing';

  @override
  String get input_hint_description_pressing => 'Description du Pressing';

  @override
  String get input_hint_birthdate_error_msg =>
      'Veuillez sélectionner votre date de naissance.';

  @override
  String get input_hint_birthdate => 'Selectionner Date de Naissance';

  @override
  String get input_hint_select_birthdate =>
      'Selectionner votre date de Naissance';

  @override
  String get movegui_info_title =>
      'MoveGui – Livraison & Transport à Moto en Guinée';

  @override
  String get movegui_info_text_1 =>
      'MoveGui est une entreprise innovante spécialisée dans la livraison de nourriture et le transport à moto en Guinée.Notre mission est de rendre la livraison plus accessible, plus transparente et plus économique pour tous.';

  @override
  String get movegui_info_text_2 =>
      'Nous proposons un tarif fixe pour chaque course, quelle que soit la distance, garantissant une transparence totale pour nos clients.Plus de surprises sur le prix, juste un service rapide, fiable et simple.';

  @override
  String get movegui_info_text_3 =>
      'Grâce à nos partenariats avec des restaurants locaux, nous offrons des livraisons à moindre coût tout en soutenant l’économie locale.MoveGui, c’est la fusion parfaite entre technologie, accessibilité et efficacité.';

  @override
  String get movegui_panel => 'Paneau de Configuration Movegui';

  @override
  String get movegui_panel_mobile => 'Panneau de Configuration ';

  @override
  String get deactivate_button_title => 'Service Indisponible';

  @override
  String get deactivate_button_message => 'Service indisponible pour le moment';

  @override
  String get deactivate_button_attach_message => 'Bientôt disponible';

  @override
  String get activate_button_attach_message => 'Disponible';

  @override
  String get module_courses_name => 'Courses';

  @override
  String get module_restaurant_name => 'Restaurant';

  @override
  String get module_patisserie_name => 'Patisserie';

  @override
  String get module_supermarche_name => 'Super Marché';

  @override
  String get module_supplier_name => 'Fournisseur';

  @override
  String get module_pressing_name => 'Pressing';

  @override
  String get pricingPerItem => 'Par pièce';

  @override
  String get pricingPerKg => 'Par kilo';

  @override
  String get pricingFixed => 'Fixe';

  @override
  String get module_discovery_name => 'Discovery';

  @override
  String get module_boulangerie_name => 'Boulangerie';

  @override
  String get module_pharmacy_name => 'Pharmacie';

  @override
  String get module_beauty_name => 'Beauté & Soins';

  @override
  String get module_store_name => 'Magasin';

  @override
  String get module_shop_name => 'Boutique';

  @override
  String get module_wholesaler_name => 'Grossiste';

  @override
  String get module_professional_name => 'Metiers';

  @override
  String get module_fast_food_name => 'Fast Food';

  @override
  String get module_category_name => 'Categorie';

  @override
  String get module_ingredient_name => 'Ingrédients';

  @override
  String get module_pastry_name => 'Patisserie';

  @override
  String get module_product_name => 'Produits';

  @override
  String get module_recipe_name => 'Recettes';

  @override
  String get module_super_market_name => 'Super Marchés';

  @override
  String get module_admin_name => 'Admin';

  @override
  String get module_employe_name => 'Employé';

  @override
  String get module_manager_name => 'Manager';

  @override
  String get module_deliver_name => 'Livreur';

  @override
  String get module_owner_name => 'Propriétaire';

  @override
  String get module_add_name => 'Ajouter';

  @override
  String get module_services_name => 'Services';

  @override
  String get module_other_name => 'Autre';

  @override
  String get module_configuration_title => 'Modules de configuration';

  @override
  String get module_configuration_subtitle =>
      'Paramétrez les éléments globaux liés aux pressings MoveGui.';

  @override
  String get module_configuration_to_complete_title =>
      'Configuration à compléter';

  @override
  String module_configuration_to_complete_subtitle(Object pressings) {
    return 'Certains $pressings nécéssitent votre attention.';
  }

  @override
  String get module_configuration_item_pressing_title => 'Pressings';

  @override
  String get module_configuration_item_pressing_subtitle =>
      'Gérez les informations et le statut des pressings.';

  @override
  String get module_configuration_item_pressing_type_service_title =>
      'Types Services Configurés';

  @override
  String get module_configuration_item_pressing_type_service_subtitle =>
      'Consultez les types de services configurés..';

  @override
  String get module_configuration_item_pressing_open_hours_title =>
      'Horaires d\'ouverture';

  @override
  String get module_configuration_item_pressing_open_hours_subtitle =>
      'Administrez les horaires d\'ouverture des pressings.';

  @override
  String get module_configuration_item_pressing_configured_services_title =>
      'Services configurés';

  @override
  String get module_configuration_item_pressing_configured_services_subtitle =>
      'Nombre de services associés aux pressings.';

  @override
  String get tooltip_add => 'Cliquez ici pour Ajouter';

  @override
  String get tooltip_all => 'Cliquez ici pour voir Tout';

  @override
  String get notification_title => 'Notifications';

  @override
  String get home_title => 'Accueil';

  @override
  String get movegui_title => 'Movegui';

  @override
  String get command_title => 'Commande';

  @override
  String get delivery_title => 'Livraison';

  @override
  String get courier_title => 'Courses';

  @override
  String get my_orders_title => 'Mes Commandes';

  @override
  String get my_deliveries_title => 'Mes Livraisons';

  @override
  String get profile_title => 'Profil';

  @override
  String get my_profile_title => 'Mon Profil';

  @override
  String get navigation_menu_tooltip => 'Navigation Menu';

  @override
  String get login_title => 'Connexion';

  @override
  String get register_title => 'Enregistrement';

  @override
  String get forget_password_title => 'Mot de pass Oublié';

  @override
  String get dashbord_title => 'Panneau de Configuration';

  @override
  String get register_admin_title => 'Enregistrement Admin';

  @override
  String get register_employe_title => 'Enregistrement Employé';

  @override
  String get register_manager_title => 'Enregistrement Manager';

  @override
  String get register_driver_title => 'Enregistrement Livreur';

  @override
  String get address_office_title => 'Bureau';

  @override
  String get address_neighbor_title => 'Voisin';

  @override
  String get address_home_title => 'Maison';

  @override
  String get address_other_title => 'Autre';

  @override
  String get address_default_title => 'Par défaut';

  @override
  String get dashboard_menu_overview => 'Vue d’ensemble';

  @override
  String get dashboard_menu_marketplace => 'Place de marché';

  @override
  String get dashboard_menu_establishments => 'Établissements';

  @override
  String get dashboard_menu_all_establishments => 'Tous les établissements';

  @override
  String get dashboard_menu_pressings => 'Pressings';

  @override
  String get dashboard_menu_all_pressings => 'Tous les pressings';

  @override
  String get dashboard_menu_add_pressing => 'Ajouter un pressing';

  @override
  String get dashboard_menu_service_types => 'Types de services';

  @override
  String get dashboard_menu_orders => 'Commandes';

  @override
  String get dashboard_menu_pharmacies => 'Pharmacies';

  @override
  String get dashboard_menu_stores => 'Magasins';

  @override
  String get dashboard_menu_pending => 'En attente';

  @override
  String get dashboard_menu_suspended => 'Suspendus';

  @override
  String get dashboard_menu_users => 'Utilisateurs';

  @override
  String get dashboard_menu_all_users => 'Tous les utilisateurs';

  @override
  String get dashboard_menu_customers => 'Clients';

  @override
  String get dashboard_menu_owners => 'Propriétaires';

  @override
  String get dashboard_menu_employees => 'Employés';

  @override
  String get dashboard_menu_couriers => 'Livreurs';

  @override
  String get dashboard_menu_blocked_users => 'Utilisateurs bloqués';

  @override
  String get dashboard_menu_all_orders => 'Toutes les commandes';

  @override
  String get dashboard_menu_new_orders => 'Nouvelles';

  @override
  String get dashboard_menu_in_progress => 'En cours';

  @override
  String get dashboard_menu_completed => 'Terminées';

  @override
  String get dashboard_menu_cancelled => 'Annulées';

  @override
  String get dashboard_menu_disputes => 'Litiges';

  @override
  String get dashboard_menu_delivery_logistics => 'Livraison et logistique';

  @override
  String get dashboard_menu_missions => 'Missions';

  @override
  String get dashboard_menu_active_deliveries => 'Livraisons en cours';

  @override
  String get dashboard_menu_delivery_zones => 'Zones de livraison';

  @override
  String get dashboard_menu_business_management => 'Gestion commerciale';

  @override
  String get dashboard_menu_finances => 'Finances';

  @override
  String get dashboard_menu_financial_overview => 'Vue financière';

  @override
  String get dashboard_menu_transactions => 'Transactions';

  @override
  String get dashboard_menu_payments => 'Paiements';

  @override
  String get dashboard_menu_commissions => 'Commissions';

  @override
  String get dashboard_menu_refunds => 'Remboursements';

  @override
  String get dashboard_menu_subscriptions_billing =>
      'Abonnements et facturation';

  @override
  String get dashboard_menu_general_overview => 'Vue générale';

  @override
  String get dashboard_menu_offers => 'Offres';

  @override
  String get dashboard_menu_active_subscriptions => 'Abonnements actifs';

  @override
  String get dashboard_menu_expired => 'Expirés';

  @override
  String get dashboard_menu_invoices => 'Factures';

  @override
  String get dashboard_menu_catalog_categories => 'Catalogue et catégories';

  @override
  String get dashboard_menu_business_types => 'Types d’établissements';

  @override
  String get dashboard_menu_categories => 'Catégories';

  @override
  String get dashboard_menu_services => 'Services';

  @override
  String get dashboard_menu_product_categories => 'Catégories de produits';

  @override
  String get dashboard_menu_products => 'Produits';

  @override
  String get dashboard_menu_promotions_loyalty => 'Promotions et fidélité';

  @override
  String get dashboard_menu_promo_codes => 'Codes promo';

  @override
  String get dashboard_menu_campaigns => 'Campagnes';

  @override
  String get dashboard_menu_loyalty_program => 'Programme de fidélité';

  @override
  String get dashboard_menu_steering => 'Pilotage';

  @override
  String get dashboard_menu_analytics_reports => 'Analyses et rapports';

  @override
  String get dashboard_menu_geographic_areas => 'Zones géographiques';

  @override
  String get dashboard_menu_support_claims => 'Support et réclamations';

  @override
  String get dashboard_menu_tickets => 'Tickets';

  @override
  String get dashboard_menu_claims => 'Réclamations';

  @override
  String get dashboard_menu_refund_requests => 'Demandes de remboursement';

  @override
  String get dashboard_menu_notifications => 'Notifications';

  @override
  String get dashboard_menu_send_notification => 'Envoyer une notification';

  @override
  String get dashboard_menu_templates => 'Modèles';

  @override
  String get dashboard_menu_history => 'Historique';

  @override
  String get dashboard_menu_administration => 'Administration';

  @override
  String get dashboard_menu_administrators => 'Administrateurs';

  @override
  String get dashboard_menu_roles_permissions => 'Rôles et permissions';

  @override
  String get dashboard_menu_activity_log => 'Journal d’activité';

  @override
  String get dashboard_menu_platform_settings => 'Paramètres de la plateforme';

  @override
  String get label_login_forget_password => 'Mot de pass oublier?';

  @override
  String get label_login => 'se connecter';

  @override
  String get label_login_web => 'Connectez-vous';

  @override
  String get label_login_connect_using => 'Ou connectez-vous via';

  @override
  String get label_login_invite => 'Invité ?';

  @override
  String get label_login_new_user => 'Nouveau ?';

  @override
  String get label_registration => 'Enregistrez-vous';

  @override
  String get label_enter_your_code => 'Entrez votre Code:';

  @override
  String get label_name => 'Nom';

  @override
  String get lable_username => 'Nom Utilisateur';

  @override
  String get label_adress => 'Adresse';

  @override
  String get label_email => 'Email';

  @override
  String get label_phone => 'Téléphone';

  @override
  String get label_role => 'Role';

  @override
  String get label_firstname => 'Nom';

  @override
  String get label_lastname => 'Prénom';

  @override
  String get label_district => 'Quartier';

  @override
  String get label_municipality => 'Commune';

  @override
  String get label_locality => 'Localité';

  @override
  String get label_birthdate => 'Date de Naissance';

  @override
  String get exception_login_message =>
      'Les identifiants utilisateur fournis sont incorrects, veuillez verifier votre email et mot de pass';

  @override
  String get tooltip_sign_in_with_google => 'Se connecter avec Google';

  @override
  String get tooltip_sign_in_with_facebook => 'Se connecter avec Facebook';

  @override
  String get tooltip_sign_in => 'Cliquez ici pour se connecter';

  @override
  String get tooltip_forget_password =>
      'Cliquez Ici pour réinitialiser votre mot de pass :)';

  @override
  String get tooltip_registration => 'Cliquez ici pour vous enregistrer :)';

  @override
  String get tooltip_btn_send => 'Cliquez ici pour envoyer votre code';

  @override
  String get tooltip_btn_add_contact => 'Ajouter un Nouveau Contact de plus';

  @override
  String get tooltip_btn_add_pressing_service => 'Ajouter un service de plus';

  @override
  String get tooltip_search_pressing_service => 'Rechercher un service';

  @override
  String get tooltip_all_pressing_services_types =>
      'Afficher tous les types de services';

  @override
  String get tooltip_btn_update => 'Modifier';

  @override
  String get tooltip_more_actions => 'Plus d\'actions';

  @override
  String get tooltip_delete => 'Supprimer';

  @override
  String get tooltip_btn_menu_colapse_yes => 'Developpe the menu';

  @override
  String get tooltip_btn_menu_colapse_no => 'Reduce the menu';

  @override
  String get profile_menu_invite_people => 'Inviter un proche';

  @override
  String get profile_menu_orders => 'Commades';

  @override
  String get profile_menu_message => 'Messages de diffusion';

  @override
  String get profile_menu_important => 'Important';

  @override
  String get profile_menu_devices => 'Appareils connectés';

  @override
  String get profile_menu_account => 'Compte';

  @override
  String get profile_menu_confidentiality => 'Confidentialité';

  @override
  String get profile_menu_discussions => 'Discussions';

  @override
  String get profile_menu_delete_account => 'Supprimer Compte';

  @override
  String get profile_menu_logout => 'Déconnexion';

  @override
  String get profile_menu_login => 'Connexion';

  @override
  String get menu_principal => 'Menu Principal';

  @override
  String get menu_preferency => 'Preférences';

  @override
  String get add => 'Ajouter';

  @override
  String get add_all => 'Tout afficher';

  @override
  String get deactif => 'Désactiver';

  @override
  String get actif => 'Activer';

  @override
  String get complete => 'Complet';

  @override
  String get incomplete => 'Incomplet';

  @override
  String get menu_main => 'Acceuil';

  @override
  String get menu_store_type => 'Types magasins';

  @override
  String get menu_store_categories => 'Magasins Categories';

  @override
  String get menu_restaurant_type => 'Restaurant Type';

  @override
  String get menu_menu => 'Menus';

  @override
  String get days => 'Jours';

  @override
  String get last_orders => 'Dernières Commandes';

  @override
  String get last_orders_subtitle => 'la liste de vos dernières Commandes';

  @override
  String get last_empty_orders_title => 'Aucune commande récente';

  @override
  String get last_empty_orders_subtitle =>
      'Les dernières commandes apparaîtront ici.';

  @override
  String get message_movegui_title => '<p>Bienvenue sur Movegui</p>';

  @override
  String get message_movegui_link => 'Créer mon mot de passe';

  @override
  String get message_movegui =>
      'Merci de nous faire confiance l\'équipe MoveGui';

  @override
  String get dashbord_movegui_title => 'Tableau de bord';

  @override
  String get dashbord_movegui_sub_title =>
      'Vue globale des commandes, revenus et utilisateurs';

  @override
  String get dashbord_orders_state_title => 'Etat des Commandes';

  @override
  String get dashbord_orders_pending => 'En attente';

  @override
  String get dashbord_orders_preparing => 'En préparation';

  @override
  String get dashbord_orders_delivering => 'En livraison';

  @override
  String get dashbord_orders_completed => 'Terminées';

  @override
  String get dashbord_orders_cancelled => 'Annulées';

  @override
  String get dashbord_orders_total => 'Total';

  @override
  String get dashboard_services_title => 'Nos Services';

  @override
  String get read_all => 'Tout lire';

  @override
  String get shopping_cart_title => 'panier';

  @override
  String get language_title => 'Langue';

  @override
  String get help_title => 'Aide';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get standard_address => 'Adresse Standard';

  @override
  String get add_new_adress_title => 'Ajouter une nouvelle Adresse';

  @override
  String get max_adress_title => 'Maximum Adresse';

  @override
  String get max_adress_message =>
      'Le nombre Maximal d\'adresse est de 5 par Utilisateur, Veuillez supprimer d\'autres';

  @override
  String get current_position => 'Actuelle Position';

  @override
  String get my_position => 'Ma Position';

  @override
  String get owner_add_dashboard_title => 'Informations Propriétaire';

  @override
  String get owner_add_dashboard_sub_title =>
      'Ajouter les détails des propriétaires.';

  @override
  String get add_slot_title => 'Ajouter un créneau';

  @override
  String get static_module_item_pressing_title => 'Pressings';

  @override
  String get static_module_item_pressing_subtitle => 'Pressings au total';

  @override
  String get static_module_item_pressing_actifs_title => 'Actifs';

  @override
  String get static_module_item_pressing_actifs_subtitle => 'Pressings Actifs';

  @override
  String get static_module_item_pressing_inactifs_title => 'Inactifs';

  @override
  String get static_module_item_pressing_inactifs_subtitle =>
      'Pressing inactifs';

  @override
  String get static_module_item_pressing_configured_services_title =>
      'Services configurés';

  @override
  String get static_module_item_pressing_configured_services_subtitle =>
      'services au total';

  @override
  String get static_module_item_pressing_incomplete_open_hours_title =>
      'Horaires Incomplets';

  @override
  String get static_module_item_pressing_incomplete_open_hours_subtitle =>
      'Pressings à completer';

  @override
  String get static_module_item_pressing_services_types_title =>
      'Types de Service';

  @override
  String get static_module_item_pressing_services_types_subtitle =>
      'Types de Services au total';

  @override
  String get static_module_item_pressing_services_types_actifs_subtitle =>
      'Services Types Actifs';

  @override
  String get static_module_item_pressing_services_types_inactifs_subtitle =>
      'Services Types Inactifs';

  @override
  String get static_module_item_pressing_owners_title => 'Propriétaires';

  @override
  String get static_module_item_pressing_owners_subtitle =>
      'Propriétaires au total';

  @override
  String get static_module_item_pressing_managers_title => 'Managers';

  @override
  String get static_module_item_pressing_managers_subtitle =>
      'Manager au total';

  @override
  String get static_module_item_pressing_employes_title => 'Employés';

  @override
  String get static_module_item_pressing_employes_subtitle =>
      'Employés au total';

  @override
  String get static_module_item_pressing_total_services_title => 'Services';

  @override
  String get static_module_item_pressing_total_services_subtitle =>
      'Services enregistrés';

  @override
  String get static_module_item_pressing_services_actifs_subtitle =>
      'Services au total';

  @override
  String get static_module_item_pressing_services_inactifs_subtitle =>
      'Services au total';

  @override
  String get image_chose_image_text => 'Choisir une image';

  @override
  String get image_change_image_text => 'Changer l\'image';

  @override
  String get image_add_image_text => 'Ajouter une Image';

  @override
  String get price_type_label => 'Type de prix';

  @override
  String get informations_title => 'Informations';

  @override
  String get informations_subtitle =>
      'Informations générales de votre pressing';

  @override
  String recent_activity_description_created(Object establishmentName) {
    return '$establishmentName à été ajouté avec success';
  }

  @override
  String recent_activity_description_updated(Object establishmentName) {
    return '$establishmentName à été modifié avec success';
  }

  @override
  String get recent_activity_title => 'Récente Activités';

  @override
  String get dark_mode_title => 'Mode Sombre';

  @override
  String get today_title => 'Aujourd\'hui';

  @override
  String get income_title => 'Revenus';

  @override
  String get income_subtitle => 'Revenus générés par les commandes';

  @override
  String get activities_title => 'Activités';

  @override
  String get last_7_days => '7 derniers jours';

  @override
  String get yesterday => 'Hier';

  @override
  String get last_30_days => '30 derniers jours';

  @override
  String get last_90_days => '90 derniers jours';

  @override
  String get period_title => 'Période';

  @override
  String get order_evolution_title => 'Évolution des commandes';

  @override
  String get order_id => 'Nr Commande';

  @override
  String get oneDay => '1J';

  @override
  String get oneWeek => '1S';

  @override
  String get oneMonth => '1M';

  @override
  String get sixMonths => '6M';

  @override
  String get oneYear => '1Y';

  @override
  String get max => 'MAX';

  @override
  String get no_order_title => 'Aucune Commande';

  @override
  String get no_order_subtitle => 'Il n\'y a pas de commandes à afficher.';

  @override
  String get day_monday => 'Lundi';

  @override
  String get day_tuessday => 'Mardi';

  @override
  String get day_wednesday => 'Mercrédi';

  @override
  String get day_thursday => 'Jeudi';

  @override
  String get day_friday => 'Vendredi';

  @override
  String get day_saturday => 'Samedi';

  @override
  String get day_sunday => 'Dimanche';

  @override
  String get customer => 'Client';

  @override
  String get establishment => 'Etablissement';

  @override
  String get amount => 'Montant';

  @override
  String get see_all => 'Voir Tout →';

  @override
  String get image_size_text => '\'JPG ou PNG, jusqu’à 5 Mo\'';

  @override
  String get select_text => 'Cliquez pour sélectionner';

  @override
  String get adress_type_title => 'Type d\'Adresse';

  @override
  String get all_f => 'Toutes';

  @override
  String get all_m => 'Tous';

  @override
  String get system => 'Système';

  @override
  String get no_authorization_title => 'Accés Refusé';
}
