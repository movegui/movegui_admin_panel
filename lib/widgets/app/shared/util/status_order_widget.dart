import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_order_view_model.dart';
import 'package:movegui_core/enum/enum_order_status.dart';
import 'package:movegui_core/extension/order_status_ui_extension.dart';

class StatusOrderWidget extends StatelessWidget {
  final OrderStatus status;

  const StatusOrderWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: status.color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
