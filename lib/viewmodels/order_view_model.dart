import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/user_view_model.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/enum/enum_order_status.dart';
import 'package:movegui_core/models/model.dart';

class OrderViewModel {
  final ModuleItemViewModel viewModel;
  final String orderId;
  final UserViewModel userViewModel;
  final num total;
  final OrderStatus status;
  final DateTime createdAt;
  OrderViewModel._({
    required this.viewModel,
    required this.orderId,
    required this.userViewModel,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  OrderViewModel.internal({
    required this.viewModel,
    required this.orderId,
    required this.userViewModel,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  factory OrderViewModel({
    required String title,
    required String orderId,
    required num total,
    required OrderStatus status,
    required String routeName,
    required DateTime createdAt,
    required UserViewModel userViewModel,
  }) => OrderViewModel._(
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: routeName,
      value: '$total',
      moduleType: ModuleType.order,
      isActive: true,
    ),
    orderId: orderId,
    userViewModel: UserViewModel(
      firstname: userViewModel.firstname,
      lastname: userViewModel.lastname,
      email: userViewModel.email,
      phone: userViewModel.phone,
      role: userViewModel.role,
      id: userViewModel.id ?? '',
      isActive: userViewModel.model.isActive ?? false,
    ),
    total: total,
    status: status,
    createdAt: createdAt,
  );

  factory OrderViewModel.fromJson(Map<String, dynamic> json) {
    final total = json['total'] as num;
    final statusName = json['status'] as String;

    return OrderViewModel._(
      viewModel: ModuleItemViewModel(
        title: json['title'] as String,
        routeName: json['routeName'] as String,
        value: '$total',
        moduleType: ModuleType.order,
        isActive: true,
      ),
      orderId: json['orderId'] as String,
      userViewModel: UserViewModel.fromJson(json['userViewModel']),
      total: total,
      status: OrderStatus.values.firstWhere(
        (status) => status.name == statusName,
      ),
      createdAt: Model.parseDateTime(json['createdAt'] as String),
    );
  }
}
