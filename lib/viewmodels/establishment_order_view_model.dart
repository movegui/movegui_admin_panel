import 'package:movegui_admin_panel/viewmodels/order_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/user_view_model.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/enum/enum_order_status.dart';

class EstablishmentOrderViewModel extends OrderViewModel {
  final EstablishmentType establishmentType;

  EstablishmentOrderViewModel._({
    required this.establishmentType,
    required super.viewModel,
    required super.orderId,
    required super.userViewModel,
    required super.total,
    required super.status,
    required super.createdAt,
  }) : super.internal();

  factory EstablishmentOrderViewModel({
    required String title,
    required String orderId,
    required UserViewModel userViewModel,
    required num total,
    required OrderStatus status,
    required String routeName,
    required EstablishmentType establishmentType,
    required DateTime createdAt,
  }) {
    final orderViewModel = OrderViewModel(
      title: title,
      orderId: orderId,
      userViewModel: userViewModel,
      total: total,
      status: status,
      routeName: routeName,
      createdAt: createdAt,
    );

    return EstablishmentOrderViewModel._(
      viewModel: orderViewModel.viewModel,
      orderId: orderViewModel.orderId,
      userViewModel: orderViewModel.userViewModel,
      total: orderViewModel.total,
      status: orderViewModel.status,
      createdAt: orderViewModel.createdAt,
      establishmentType: establishmentType,
    );
  }

  factory EstablishmentOrderViewModel.fromJson(Map<String, dynamic> json) {
    final order = OrderViewModel.fromJson(json);

    return EstablishmentOrderViewModel._(
      viewModel: order.viewModel,
      orderId: order.orderId,
      userViewModel: order.userViewModel,
      total: order.total,
      status: order.status,
      createdAt: order.createdAt,
      establishmentType: EstablishmentType.fromJson(json['establishmentType']),
    );
  }
}
