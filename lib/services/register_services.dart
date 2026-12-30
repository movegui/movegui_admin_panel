import 'package:faker/faker.dart';
import 'package:get_it/get_it.dart';
import 'package:movegui_admin_panel/services/authentification_service.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/establishment_members_service.dart';
import 'package:movegui_admin_panel/services/form_services/adress_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/person_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_article_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_services_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_services_type_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/user_form_service.dart';
import 'package:movegui_admin_panel/services/image_service.dart';
import 'package:movegui_admin_panel/services/patisseries_service.dart';
import 'package:movegui_admin_panel/services/pressing_service.dart';
import 'package:movegui_admin_panel/services/pressing_services_types_service.dart';
import 'package:movegui_admin_panel/services/professionnel_service.dart';
import 'package:movegui_admin_panel/services/recent_activities_service.dart';
import 'package:movegui_admin_panel/services/restaurants_service.dart';
import 'package:movegui_admin_panel/services/seed_service.dart';
import 'package:movegui_admin_panel/services/super_markts_service.dart';
import 'package:movegui_admin_panel/services/suppliers_service.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_admin_panel/util/person_form_controller.dart';
import 'package:movegui_admin_panel/util/pressing_form_controller.dart';
import 'package:movegui_admin_panel/util/pressing_service_form_controller.dart';
import 'package:movegui_admin_panel/util/pressing_service_type_form_controller.dart';
import 'package:movegui_admin_panel/util/product_form_controller.dart';
import 'package:movegui_admin_panel/util/user_form_controller.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_order_view_model.dart';
import 'package:movegui_core/config/env.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_product_model.dart';
import 'package:movegui_core/services/address_service.dart';
import 'package:movegui_core/services/api_service.dart';
import 'package:movegui_core/services/location_service.dart';

final getIt = GetIt.instance;

void initServices(Env env) {
  // getIt.registerLazySingleton<CategoriesService>(() => CategoriesService());
  final api = ApiService(env);

  getIt.registerLazySingleton<SuppliersService>(
    () => SuppliersService(api: api, seedService: getIt<SeedService>()),
  );

  getIt.registerLazySingleton<RestaurantsService>(
    () => RestaurantsService(api: api, seedService: getIt<SeedService>()),
  );

  getIt.registerLazySingleton<PatisseriesService>(
    () => PatisseriesService(api: api, seedService: getIt<SeedService>()),
  );
  getIt.registerLazySingleton<SuperMarktsService>(
    () => SuperMarktsService(api: api, seedService: getIt<SeedService>()),
  );
  getIt.registerLazySingleton<EstablishmentMembersService>(
    () => EstablishmentMembersService(
      api: api,
      seedService: getIt<SeedService>(),
    ),
  );
  getIt.registerLazySingleton<PressingService>(
    () => PressingService(
      api: api,
      userService: UserService(api: api, seedService: getIt<SeedService>()),
      fromJsonService: LaundryCatalogItemModel.fromJson,
      establishmentMembersService: EstablishmentMembersService(
        api: api,
        seedService: getIt<SeedService>(),
      ),
      seedService: getIt<SeedService>(),
    ),
  );
  getIt.registerLazySingleton<ProfessionnelService>(
    () => ProfessionnelService(api: api, seedService: getIt<SeedService>()),
  );
  getIt.registerLazySingleton<PressingServicesTypesService>(
    () => PressingServicesTypesService(
      api: api,
      seedService: getIt<SeedService>(),
    ),
  );
  getIt.registerLazySingleton<UserService>(
    () => UserService(api: api, seedService: getIt<SeedService>()),
  );

  getIt.registerLazySingleton<AuthentificationService>(
    () => AuthentificationService(api: api, userService: getIt<UserService>()),
  );
  getIt.registerLazySingleton<ImageService>(() => ImageService());
  getIt.registerLazySingleton<LocationService>(() => LocationService(api: api));
  getIt.registerLazySingleton<AddressService>(
    () => AddressService(api: api, locationService: getIt<LocationService>()),
  );
  getIt.registerLazySingleton<SeedService>(
    () => SeedService(api: api, faker: Faker()),
  );
  getIt.registerLazySingleton<RecentActiviesService>(
    () => RecentActiviesService(api: api, seedService: getIt<SeedService>()),
  );
  getIt.registerLazySingleton<DashboardService>(
    () => DashboardService(
      api: api,
      seedService: getIt<SeedService>(),
      userService: getIt<UserService>(),
      recentActiviesService: getIt<RecentActiviesService>(),
    ),
  );
  getIt.registerLazySingleton<DashboardService<EstablishmentOrderViewModel>>(
    () => DashboardService(
      api: api,
      seedService: getIt<SeedService>(),
      userService: getIt<UserService>(),
      recentActiviesService: getIt<RecentActiviesService>(),
    ),
  );

  getIt.registerLazySingleton<AdressFormService>(
    () => AdressFormService(
      api: api,
      seedService: getIt<SeedService>(),
      controllerFactory: () {
        return AddressFormController();
      },
    ),
  );
  getIt.registerLazySingleton<PersonFormService>(
    () => PersonFormService(
      api: api,
      adressFormService: getIt<AdressFormService>(),
      seedService: getIt<SeedService>(),
      controllerFactory: () {
        return PersonFormController();
      },
    ),
  );

  getIt.registerLazySingleton<UserFormService>(
    () => UserFormService(
      personFormService: getIt<PersonFormService>(),
      api: api,
      controllerFactory: () {
        return UserFormController();
      },
      seedService: getIt<SeedService>(),
    ),
  );

  getIt.registerLazySingleton<PressingServicesTypeFormService>(
    () => PressingServicesTypeFormService(
      seedService: getIt<SeedService>(),
      controllerFactory: () {
        return PressingServiceTypeFormController();
      },
      api: api,
    ),
  );

  getIt.registerLazySingleton<PressingArticleFormService>(
    () => PressingArticleFormService(
      seedService: getIt<SeedService>(),
      controllerFactory: () {
        return ProductFormController<LaundryProductModel>();
      },
      api: api,
    ),
  );

  getIt.registerLazySingleton<PressingServicesFormService>(
    () => PressingServicesFormService(
      seedService: getIt<SeedService>(),
      controllerFactory: () {
        return PressingServiceFormController();
      },
      api: api,
      servicesTypeFormService: getIt<PressingServicesTypeFormService>(),
      articleFormService: getIt<PressingArticleFormService>(),
    ),
  );

  getIt.registerLazySingleton<PressingFormService>(
    () => PressingFormService(
      api: api,
      userFormService: getIt<UserFormService>(),
      seedService: getIt<SeedService>(),
      controllerFactory: () {
        return PressingFormController();
      },
      servicesFormService: getIt<PressingServicesFormService>(),
    ),
  );

  //
}
