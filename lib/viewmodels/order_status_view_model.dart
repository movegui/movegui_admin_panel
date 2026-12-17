import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/enum/enum_order_status.dart';

class OrderStatusViewModel {
  final OrderStatus status;
  final ModuleItemViewModel viewModel;
  const OrderStatusViewModel._({required this.status, required this.viewModel});

  factory OrderStatusViewModel({
    required OrderStatus status,
    required String title,
    required String value,
  }) {
    return OrderStatusViewModel._(
      status: status,
      viewModel: ModuleItemViewModel(
        title: title,
        routeName: '',
        value: value,
        moduleType: ModuleType.order_status,
        isActive: int.parse(value) > 0,
      ),
    );
  }
}
