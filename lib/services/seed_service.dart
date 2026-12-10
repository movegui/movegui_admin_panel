import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:faker/faker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/services/api_service.dart';
import 'package:movegui_admin_panel/widgets/app/shared/order_evolution_panel.dart';
import 'package:movegui_core/enum/enum_establishment_category.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/adress_model.dart';
import 'package:movegui_core/models/geo_cordinates_model.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';
import 'package:movegui_core/models/laundry/laundry_product_model.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:movegui_core/models/open_hours_model.dart';
import 'package:movegui_core/models/person_model.dart';
import 'package:movegui_core/models/user/user_model.dart';
import 'package:uuid/uuid.dart';

class SeedService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final ApiService api;
  final Faker faker;

  SeedService({required this.api, required this.faker});

  Future<LaundryModel> generatePressing() async => LaundryModel(
    id: Uuid().v4(),
    name: faker.company.name(),
    createdAt: DateTime.now(),
    description: faker.company.random.fromPattern(['description']),
    address: await getgeneratedAdress(),
    /*
    staff: [
      await getGeneratedUserModel(UserRole.Owner),
      await getGeneratedUserModel(UserRole.Manager),
      await getGeneratedUserModel(UserRole.Employe),
    ],
    */
    email: faker.internet.email(),
    imageUrl: faker.image.toString(),
    phone: faker.phoneNumber.de(),
    weeklyHours: [
      OpenHoursModel(
        day: 'lundi',
        isOpen: true,
        slots: [
          OpeningTimeSlot(
            openingTime: TimeOfDay(hour: 09, minute: 00),
            closingTime: TimeOfDay(hour: 17, minute: 30),
          ),
        ],
      ),
      OpenHoursModel(
        day: 'Mardi',
        isOpen: true,
        slots: [
          OpeningTimeSlot(
            openingTime: TimeOfDay(hour: 09, minute: 00),
            closingTime: TimeOfDay(hour: 17, minute: 30),
          ),
        ],
      ),
      OpenHoursModel(
        day: 'Mercredi',
        isOpen: true,
        slots: [
          OpeningTimeSlot(
            openingTime: TimeOfDay(hour: 09, minute: 00),
            closingTime: TimeOfDay(hour: 17, minute: 30),
          ),
        ],
      ),
      OpenHoursModel(
        day: 'Jeudi',
        isOpen: true,
        slots: [
          OpeningTimeSlot(
            openingTime: TimeOfDay(hour: 09, minute: 00),
            closingTime: TimeOfDay(hour: 17, minute: 30),
          ),
        ],
      ),
      OpenHoursModel(
        day: 'Vendredi',
        isOpen: false,
        slots: [
          OpeningTimeSlot(
            openingTime: TimeOfDay(hour: 09, minute: 00),
            closingTime: TimeOfDay(hour: 17, minute: 30),
          ),
        ],
      ),
      OpenHoursModel(
        day: 'Samedi',
        isOpen: true,
        slots: [
          OpeningTimeSlot(
            openingTime: TimeOfDay(hour: 09, minute: 00),
            closingTime: TimeOfDay(hour: 17, minute: 30),
          ),
        ],
      ),
      OpenHoursModel(day: 'Dimanche', isOpen: false, slots: []),
    ],

    rating: 0,
    reviewCount: 0,
    establishmentType: EstablishmentType.laundry,
    establishmentCategory: EstablishmentCategory.laundry_etablishment,
    suppliers: [],
  );

  Future<LaundryCatalogItemModel> getGeneratedPressingService() async =>
      LaundryCatalogItemModel(
        id: Uuid().v4(),
        serviceType: LaundryServiceTypeModel(
          id: '003',
          name: 'Nettoyage à sec',
          description: 'Nettoyage spécial pour tissus délicats',
          pricingType: PricingType.fixed,
          createdAt: DateTime.now(),
          /*
          iconName: 'checkroom',
          colorValue: 'blue',
          */
          isActive: true,
        ),
        minPrice: 1000,
        maxPrice: 5000,
        basePrice: 1000,
        estimatedDuration: Duration(hours: 2),
        name: faker.food.restaurant(),
        createdAt: DateTime.now(),
        description: faker.person.name(),
        isActive: true,
        productId: '',
        establishmentCategory: EstablishmentCategory.laundry_etablishment,
      );

  Future<PersonModel> getGeneratedPerson() async => PersonModel(
    id: Uuid().v4(),
    name: faker.person.name(),
    createdAt: DateTime.now(),
    firstName: faker.person.firstName(),
    lastName: faker.person.lastName(),
    profileImageUrl:
        null, //'https://i.pravatar.cc/200?img=${faker.randomGenerator.integer(70, min: 1)}',
    email: faker.internet.email(),
    phone: faker.phoneNumber.de(),
    gender: 'm',
    birthDate: faker.date.dateTime(),
    addresses: [
      AdressModel(
        address: faker.address.streetName(),
        id: Uuid().v4(),
        name: faker.address.streetAddress(),
        createdAt: DateTime.now(),
        district: faker.address.city(),
        minucipality: 'di',
        geoCordinates: GeoCordinatesModel(
          longitude: faker.geo.longitude(),
          latitude: faker.geo.latitude(),
        ),
        adressType: AdressType.home,
      ),
    ],
  );

  Future<AdressModel> getgeneratedAdress() async => AdressModel(
    address: faker.address.streetName(),
    id: Uuid().v4(),
    name: faker.address.streetAddress(),
    createdAt: DateTime.now(),
    district: faker.address.city(),
    minucipality: 'di',
    geoCordinates: GeoCordinatesModel(
      longitude: faker.geo.longitude(),
      latitude: faker.geo.latitude(),
    ),
    adressType: AdressType.home,
  );

  Future<UserModel> getGeneratedUserModel(UserRole? role) async => UserModel(
    updatedAt: DateTime.now(),
    id: Uuid().v4(),
    name: faker.person.name(),
    createdAt: DateTime.now(),
    username: faker.internet.email(),
    isVerified: false,
    role: role ?? UserRole.Guest,
    personModel: await getGeneratedPerson(),
    isActive: true,
  );

  Future<LaundryServiceTypeModel>
  generatePressingTypeModel() async => LaundryServiceTypeModel(
    id: Uuid().v4(),
    name: faker.company.name(),
    description: faker.randomGenerator.fromPattern([
      'Pressing professionnel proposant  lavage, repassage et nettoyage spécialisé...,.',
    ]),

    pricingType: PricingType.fixed,
    createdAt: DateTime.now(),
    /*
    iconName: 'checkroom',
    colorValue: 'blue',
    */
    isActive: true,
  );

  Future<LaundryProductModel> generatePressingArticle() async =>
      LaundryProductModel(
        id: Uuid().v4(),
        name: faker.lorem.word(),
        createdAt: DateTime.now(),
        price: faker.randomGenerator.decimal(scale: 2),
        supplierId: Uuid().v4(),
        imageUrl: faker.image.loremPicsum(),
        category: faker.company.name(),
        isAvailable: true,
        currency: 'GNF',
        description: faker.company.name(),
        establishmentCategory: EstablishmentCategory.laundry_etablishment,
      );

  Future<Map<String, int>> orderEvolutionData(
    OrderEvolutionPeriod period,
  ) async {
    final now = DateTime.now();

    final int count = switch (period) {
      OrderEvolutionPeriod.oneDay => 24,
      OrderEvolutionPeriod.oneWeek => 7,
      OrderEvolutionPeriod.oneMonth => 30,
      OrderEvolutionPeriod.sixMonths => 6,
      OrderEvolutionPeriod.oneYear => 12,
      OrderEvolutionPeriod.max => 36,
    };
    final random = math.Random(42);
    final Map<String, int> data = {};

    for (int i = 0; i < count; i++) {
      late final String key;

      if (period == OrderEvolutionPeriod.oneDay) {
        key = '${i.toString().padLeft(2, '0')}H';
      } else {
        late final DateTime date;

        if (period == OrderEvolutionPeriod.oneWeek ||
            period == OrderEvolutionPeriod.oneMonth) {
          date = DateTime(now.year, now.month, now.day - (count - 1 - i));
        } else {
          date = DateTime(now.year, now.month - (count - 1 - i), 1);
        }

        key =
            '${date.year}-'
            '${date.month.toString().padLeft(2, '0')}-'
            '${date.day.toString().padLeft(2, '0')}';
      }

      data[key] = 5 + random.nextInt(40);
    }

    return data;
  }
}
