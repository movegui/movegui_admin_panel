import 'package:movegui_admin_panel/models/progression_data_count_model.dart';
import 'package:movegui_admin_panel/models/progression_data_model_revenue.dart';
import 'package:movegui_core/models/dashboard/dashboard_model_data.dart';

class DashbordProgressionDataModel extends DashboardModelData {
  final ProgressionDataCountModel order;
  final ProgressionDataCountModel customer;
  final ProgressionDataCountModel establishment;
  final ProgressionDataModelRevenue revenue;
  final int totalEstablishments;

  DashbordProgressionDataModel({
    required this.order,
    required this.customer,
    required this.establishment,
    required this.revenue,
    required super.totalOrders,
    required super.pendingOrders,
    required super.preparingOrders,
    required super.deliveringOrders,
    required super.completedOrders,
    required super.cancelledOrders,
    required super.totalCustomers,
    required super.totalDrivers,
    required super.onlineDrivers,
    required super.restaurants,
    required super.pressings,
    required super.supermarkets,
    required super.pharmacies,
    required super.totalRevenue,
    required this.totalEstablishments,
  });

  factory DashbordProgressionDataModel.empty() => DashbordProgressionDataModel(
    order: ProgressionDataCountModel.empty(),
    customer: ProgressionDataCountModel.empty(),
    establishment: ProgressionDataCountModel.empty(),
    revenue: ProgressionDataModelRevenue.empty(),
    totalOrders: 0,
    pendingOrders: 0,
    preparingOrders: 0,
    deliveringOrders: 0,
    completedOrders: 0,
    cancelledOrders: 0,
    totalCustomers: 0,
    totalDrivers: 0,
    onlineDrivers: 0,
    restaurants: 0,
    pressings: 0,
    supermarkets: 0,
    pharmacies: 0,
    totalRevenue: 0,
    totalEstablishments: 0,
  );
}
