import 'dart:core';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/models/progression_data_count_model.dart';
import 'package:movegui_admin_panel/models/progression_data_model_revenue.dart';
import 'package:movegui_admin_panel/services/abstract_service.dart';
import 'package:movegui_admin_panel/services/recent_activities_service.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_admin_panel/viewmodels/order_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/recent_activity_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/user_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/order_evolution_panel.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/enum/enum_establishment_role.dart';
import 'package:movegui_core/enum/enum_order_status.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';

class DashboardService<M extends OrderViewModel> extends AbstractService {
  final UserService userService;
  final RecentActiviesService recentActiviesService;

  DashboardService({
    required super.api,
    required super.seedService,
    required this.userService,
    required this.recentActiviesService,
  });

  Future<DashbordProgressionDataModel> loadDashboardItems(
    FirebaseFirestore firestore,
  ) async {
    try {
      final totalEstablishments = await _getEstablishmentsCount(
        firestore: firestore,
      );
      final ordersProgress = await orderProgressionValues(firestore);
      final customersProgress = await customerProgressionValues(firestore);
      final establishmentProgress = await establishmentProgressionValues(
        firestore,
      );
      final revenuProgress = await revenueProgressionValues(firestore);
      final modelData = await getCollectionsTotal(firestore);
      return DashbordProgressionDataModel(
        totalOrders: modelData.totalOrders,
        pendingOrders: modelData.totalCustomers,
        preparingOrders: modelData.preparingOrders,
        deliveringOrders: modelData.deliveringOrders,
        completedOrders: modelData.completedOrders,
        cancelledOrders: modelData.cancelledOrders,
        totalCustomers: modelData.totalDrivers,
        totalDrivers: modelData.totalDrivers,
        onlineDrivers: modelData.onlineDrivers,
        restaurants: modelData.restaurants,
        pressings: modelData.pressings,
        supermarkets: modelData.supermarkets,
        pharmacies: modelData.pharmacies,
        totalRevenue: modelData.totalRevenue,
        totalEstablishments: totalEstablishments,

        order: ProgressionDataCountModel(
          todayCount: ordersProgress.todayCount,
          yesterdayCount: ordersProgress.yesterdayCount,
          beforeCount: ordersProgress.beforeCount,
          weekCount: ordersProgress.weekCount,
          monthCount: ordersProgress.monthCount,
          yearCount: ordersProgress.yearCount,
        ),
        customer: ProgressionDataCountModel(
          todayCount: customersProgress.todayCount,
          yesterdayCount: customersProgress.yesterdayCount,
          beforeCount: customersProgress.beforeCount,
          weekCount: customersProgress.weekCount,
          monthCount: customersProgress.monthCount,
          yearCount: customersProgress.yearCount,
        ),
        establishment: ProgressionDataCountModel(
          todayCount: establishmentProgress.todayCount,
          yesterdayCount: establishmentProgress.yesterdayCount,
          beforeCount: establishmentProgress.beforeCount,
          weekCount: establishmentProgress.weekCount,
          monthCount: establishmentProgress.monthCount,
          yearCount: establishmentProgress.yearCount,
        ),
        revenue: ProgressionDataModelRevenue(
          todayRevenue: revenuProgress.todayRevenue,
          yesterdayRevenue: revenuProgress.yesterdayRevenue,
          beforeRevenue: revenuProgress.beforeRevenue,
          weekRevenue: revenuProgress.weekRevenue,
          montRevenue: revenuProgress.montRevenue,
          yearRevenue: revenuProgress.yearRevenue,
        ),
      );
    } catch (e) {
      // Comportement existant conservé. En production, journaliser l'erreur.
      return DashbordProgressionDataModel.empty();
    }
  }

  static Future<int> _getCount(Query<Map<String, dynamic>> query) async {
    final snapshot = await query.count().get();
    return snapshot.count ?? 0;
  }

  static Future<num> _sumRevenue(FirebaseFirestore firestore) async {
    final snapshot = await firestore
        .collection(MoveGuiCollections.COLLECTION_ORDERS)
        .where('paymentStatus', isEqualTo: 'paid')
        .get();

    num total = 0;
    for (final doc in snapshot.docs) {
      final amount = doc.data()['totalAmount'];
      if (amount is num) total += amount;
    }
    return total;
  }

  String formatGnf(num value) {
    final raw = value.round().toString();
    final buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      final reverseIndex = raw.length - i;
      buffer.write(raw[i]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write(' ');
      }
    }
    return '${buffer.toString()} GNF';
  }

  Future<int> _getCountWithTimeInterval(
    String collectionName,
    DateTime start,
    DateTime end, {
    FirebaseFirestore? firestore,
  }) async {
    if (!start.isBefore(end)) {
      throw ArgumentError('start doit précéder end');
    }
    final db = firestore ?? FirebaseFirestore.instance;
    return _getCount(
      db
          .collection(collectionName)
          .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('createdAt', isLessThan: Timestamp.fromDate(end)),
    );
  }

  Future<int> _getCustomersCount({
    required DateTime start,
    required DateTime end,
    FirebaseFirestore? firestore,
  }) async {
    final db = firestore ?? FirebaseFirestore.instance;
    final snapshot = await db
        .collection(MoveGuiCollections.COLLECTION_USERS)
        .where('role', isEqualTo: UserRole.User.name)
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('createdAt', isLessThan: Timestamp.fromDate(end))
        .count()
        .get();

    return snapshot.count ?? 0;
  }

  Future<int> _getEstablishmentsCount({
    DateTime? start,
    DateTime? end,
    FirebaseFirestore? firestore,
  }) async {
    final collections = [
      MoveGuiCollections.COLLECTION_RESTAURANTS,
      MoveGuiCollections.COLLECTION_PRESSINGS,
      MoveGuiCollections.COLLECTION_SUPER_MARKETS,
      MoveGuiCollections.COLLECTION_PHARMACIES,
    ];

    final db = firestore ?? FirebaseFirestore.instance;

    final results = await Future.wait(
      collections.map(
        (collectionName) => start != null && end != null
            ? _getCountWithTimeInterval(
                collectionName,
                start,
                end,
                firestore: db,
              )
            : _getCount(db.collection(collectionName)),
      ),
    );

    return results.fold<int>(0, (total, counti) => total + counti);
  }

  Future<num> _getRevenue({
    required DateTime start,
    required DateTime end,
    FirebaseFirestore? firestore,
  }) async {
    final db = firestore ?? FirebaseFirestore.instance;
    final snapshot = await db
        .collection(MoveGuiCollections.COLLECTION_ORDERS)
        .where('paymentStatus', isEqualTo: 'paid')
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('createdAt', isLessThan: Timestamp.fromDate(end))
        .get();

    num total = 0;

    for (final doc in snapshot.docs) {
      final amount = doc.data()['totalAmount'];
      if (amount is num) {
        total += amount;
      }
    }

    return total;
  }

  Future<ProgressionDataCountModel> establishmentProgressionValues(
    FirebaseFirestore firestore,
  ) async {
    final results = await Future.wait<int>([
      _getEstablishmentsCount(start: today, end: now, firestore: firestore),
      _getEstablishmentsCount(
        start: yesterday,
        end: today,
        firestore: firestore,
      ),
      _getEstablishmentsCount(
        start: beforeYesterday,
        end: yesterday,
        firestore: firestore,
      ),
      _getEstablishmentsCount(
        start: lastWeek,
        end: today,
        firestore: firestore,
      ),
      _getEstablishmentsCount(
        start: lastMonth,
        end: thisMonth,
        firestore: firestore,
      ),
      _getEstablishmentsCount(
        start: lastYear,
        end: thisYear,
        firestore: firestore,
      ),
    ]);

    return ProgressionDataCountModel(
      todayCount: results[0],
      yesterdayCount: results[1],
      beforeCount: results[2],
      weekCount: results[3],
      monthCount: results[4],
      yearCount: results[5],
    );
  }

  Future<ProgressionDataModelRevenue> revenueProgressionValues(
    FirebaseFirestore firestore,
  ) async {
    final results = await Future.wait<num>([
      _getRevenue(start: today, end: now, firestore: firestore),
      _getRevenue(start: yesterday, end: today, firestore: firestore),
      _getRevenue(start: beforeYesterday, end: yesterday, firestore: firestore),
      _getRevenue(start: lastWeek, end: today, firestore: firestore),
      _getRevenue(start: lastMonth, end: thisMonth, firestore: firestore),
      _getRevenue(start: lastYear, end: thisYear, firestore: firestore),
    ]);

    return ProgressionDataModelRevenue(
      todayRevenue: results[0],
      yesterdayRevenue: results[1],
      beforeRevenue: results[2],
      weekRevenue: results[3],
      montRevenue: results[4],
      yearRevenue: results[5],
    );
  }

  Future<ProgressionDataCountModel> customerProgressionValues(
    FirebaseFirestore firestore,
  ) async {
    final results = await Future.wait<int>([
      _getCustomersCount(start: today, end: now, firestore: firestore),
      _getCustomersCount(start: yesterday, end: today, firestore: firestore),
      _getCustomersCount(
        start: beforeYesterday,
        end: yesterday,
        firestore: firestore,
      ),
      _getCustomersCount(start: lastWeek, end: today, firestore: firestore),
      _getCustomersCount(
        start: lastMonth,
        end: thisMonth,
        firestore: firestore,
      ),
      _getCustomersCount(start: lastYear, end: thisYear, firestore: firestore),
    ]);

    return ProgressionDataCountModel(
      todayCount: results[0],
      yesterdayCount: results[1],
      beforeCount: results[2],
      weekCount: results[3],
      monthCount: results[4],
      yearCount: results[5],
    );
  }

  Future<ProgressionDataCountModel> orderProgressionValues(
    FirebaseFirestore firestore,
  ) async {
    final collection = MoveGuiCollections.COLLECTION_ORDERS;

    final results = await Future.wait<int>([
      _getCountWithTimeInterval(collection, today, now, firestore: firestore),
      _getCountWithTimeInterval(
        collection,
        yesterday,
        today,
        firestore: firestore,
      ),
      _getCountWithTimeInterval(
        collection,
        beforeYesterday,
        yesterday,
        firestore: firestore,
      ),
      _getCountWithTimeInterval(
        collection,
        lastWeek,
        today,
        firestore: firestore,
      ),
      _getCountWithTimeInterval(
        collection,
        lastMonth,
        thisMonth,
        firestore: firestore,
      ),
      _getCountWithTimeInterval(
        collection,
        lastYear,
        thisYear,
        firestore: firestore,
      ),
    ]);

    return ProgressionDataCountModel(
      todayCount: results[0],
      yesterdayCount: results[1],
      beforeCount: results[2],
      weekCount: results[3],
      monthCount: results[4],
      yearCount: results[5],
    );
  }

  Future<DashboardModelData> getCollectionsTotal(
    FirebaseFirestore firestore,
  ) async {
    final orders = firestore.collection(MoveGuiCollections.COLLECTION_ORDERS);
    final results = await Future.wait<int>([
      _getCount(orders),
      _getCount(orders.where('status', isEqualTo: OrderStatus.pending.name)),
      _getCount(orders.where('status', isEqualTo: OrderStatus.inProgress.name)),
      _getCount(orders.where('status', isEqualTo: OrderStatus.delivered.name)),
      _getCount(orders.where('status', isEqualTo: OrderStatus.completed.name)),
      _getCount(orders.where('status', isEqualTo: OrderStatus.cancelled.name)),
      _getCount(
        firestore
            .collection(MoveGuiCollections.COLLECTION_ESTABLISHMENTS_MEMBERS)
            .where('role', isEqualTo: UserRole.User.name),
      ),
      _getCount(
        firestore
            .collection(MoveGuiCollections.COLLECTION_DRIVERS)
            .where('role', isEqualTo: EstablishmentRole.driver.name),
      ),
      _getCount(
        firestore
            .collection(MoveGuiCollections.COLLECTION_DRIVERS)
            .where('online', isEqualTo: true),
      ),
      _getCount(
        firestore.collection(MoveGuiCollections.COLLECTION_RESTAURANTS),
      ),
      _getCount(firestore.collection(MoveGuiCollections.COLLECTION_PRESSINGS)),
      _getCount(
        firestore.collection(MoveGuiCollections.COLLECTION_SUPER_MARKETS),
      ),
      _getCount(firestore.collection(MoveGuiCollections.COLLECTION_PHARMACIES)),
    ]);

    final totalRevenue = await _sumRevenue(firestore);

    return DashboardModelData(
      totalOrders: results[0],
      pendingOrders: results[1],
      preparingOrders: results[2],
      deliveringOrders: results[3],
      completedOrders: results[4],
      cancelledOrders: results[5],
      totalCustomers: results[6],
      totalDrivers: results[7],
      onlineDrivers: results[8],
      restaurants: results[9],
      pressings: results[10],
      supermarkets: results[11],
      pharmacies: results[12],
      totalRevenue: totalRevenue,
    );
  }

  // =====================================================
  // TODAY
  // =====================================================
  Future<Map<String, int>> _getOneDayOrdersEvolution() {
    final now = DateTime.now();

    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));

    return _generateOrders(start, end, groupByHour: true);
  }

  // =====================================================
  // one Week
  // =====================================================

  Future<Map<String, int>> _getOneWeekOrdersEvolution() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day - 6);
    final end = DateTime(now.year, now.month, now.day + 1);
    return _generateOrders(start, end, groupByHour: false);
  }

  // =====================================================
  // LAST 30 DAYS
  // =====================================================

  Future<Map<String, int>> _getOneMonthOrdersEvolution() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day - 29);
    final end = DateTime(now.year, now.month, now.day + 1);
    return _generateOrders(start, end, groupByHour: false);
  }

  // =====================================================
  // LAST SIX MONTHS
  // =====================================================

  Future<Map<String, int>> _getSixMonthsOrdersEvolution() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month - 6, now.day);
    final end = DateTime(now.year, now.month, now.day + 1);
    return _generateOrders(start, end, groupByHour: false);
  }

  // =====================================================
  // LAST ONE YEAR
  // =====================================================

  Future<Map<String, int>> _getOneYearOrdersEvolution() {
    final now = DateTime.now();
    final start = DateTime(now.year - 1, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day + 1);
    return _generateOrders(start, end, groupByHour: false);
  }

  // =====================================================
  // LAST 3 YEARS
  // =====================================================

  Future<Map<String, int>> _getMaxOrdersEvolution() {
    final now = DateTime.now();
    final start = DateTime(now.year - 3, now.month, now.day);
    final end = DateTime(now.year, now.month, now.day + 1);
    return _generateOrders(start, end, groupByHour: false);
  }

  Future<Map<String, int>> _generateOrders(
    DateTime start,
    DateTime end, {
    required bool groupByHour,
  }) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(MoveGuiCollections.COLLECTION_ORDERS)
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('createdAt', isLessThan: Timestamp.fromDate(end))
        .get();
    final Map<String, int> ordersData = {};

    final collection = FirebaseFirestore.instance.collection(
      MoveGuiCollections.COLLECTION_ORDERS,
    );

    final sample = await collection.limit(3).get();

    debugPrint('Collection: ${collection.path}');
    debugPrint('Documents exemples: ${sample.docs.length}');

    for (final doc in sample.docs) {
      final data = doc.data();

      debugPrint('Document: ${doc.id}');
      debugPrint('createdAt: ${data['createdAt']}');
      debugPrint('Type: ${data['createdAt']?.runtimeType}');
    }

    debugPrint('Start: $start');
    debugPrint('End: $end');
    debugPrint('Commandes trouvées: ${snapshot.docs.length}');

    for (final doc in snapshot.docs) {
      final timestamp = doc['createdAt'] as Timestamp;
      final date = timestamp.toDate();
      String key = '';
      if (groupByHour) {
        key = '${date.hour.toString().padLeft(2, '0')}H';
      } else {
        key = key =
            '${date.year}-'
            '${date.month.toString().padLeft(2, '0')}-'
            '${date.day.toString().padLeft(2, '0')}';
      }

      ordersData[key] = (ordersData[key] ?? 0) + 1;
    }
    return ordersData;
  }

  // =====================================================
  // PERIOD SELECTION
  // =====================================================

  Future<Map<String, int>> getOrdersEvolution(OrderEvolutionPeriod period) {
    switch (period) {
      case OrderEvolutionPeriod.oneDay:
        return _getOneDayOrdersEvolution();
      case OrderEvolutionPeriod.oneWeek:
        return _getOneWeekOrdersEvolution();
      case OrderEvolutionPeriod.oneMonth:
        return _getOneMonthOrdersEvolution();
      case OrderEvolutionPeriod.sixMonths:
        return _getSixMonthsOrdersEvolution();
      case OrderEvolutionPeriod.oneYear:
        return _getOneYearOrdersEvolution();
      case OrderEvolutionPeriod.max:
        return _getMaxOrdersEvolution();
    }
  }

  Stream<List<M>> getLatestOrders({
    int limit = 5,
    required M Function(Map<String, dynamic>) fromJson,
  }) {
    return FirebaseFirestore.instance
        .collection(getCollectionName())
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .asyncMap((snapshots) async {
          if (snapshots.docs.isEmpty) {
            if (api.env.enableDemoData) {
              return (await seedService.getLatestOrders().first).cast<M>();
            }
            return [];
          }
          return snapshots.docs.map((doc) => fromJson(doc.data())).toList();
        });
  }

  Future<UserViewModel> getCustomerData({required String customerId}) {
    return userService.getCustomerData(customerId: customerId);
  }

  Stream<List<RecentActivityViewModel>> getRecentActivities() {
    return recentActiviesService.getRecentActivities();
  }

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_ORDERS;
  }
}

final now = DateTime.now();
final today = _startOfDay(now);
final yesterday = DateTime(today.year, today.month, today.day - 1);
final beforeYesterday = DateTime(today.year, today.month, today.day - 2);
final lastWeek = DateTime(today.year, today.month, today.day - 7);
final thisMonth = DateTime(now.year, now.month, 1);
final lastMonth = DateTime(now.year, now.month - 1, 1);
final thisYear = DateTime(now.year, 1, 1);
final lastYear = DateTime(now.year - 1, 1, 1);
DateTime _startOfDay(DateTime date) =>
    DateTime(date.year, date.month, date.day);
