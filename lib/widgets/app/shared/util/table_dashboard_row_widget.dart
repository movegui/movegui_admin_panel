
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/methods/functions.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_order_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/status_order_widget.dart';
import 'package:movegui_admin_panel/extension/establishment_type_localization.dart';
import 'package:movegui_core/extension/config_type_ui_extension.dart';

class TableDashboardRowWidget<M extends EstablishmentOrderViewModel>
    extends StatelessWidget {
  final M order;

  const TableDashboardRowWidget({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final day = getDay(order.createdAt.weekday, context);

    final serviceColor = order.establishmentType.module.color;

    const primaryTextColor = Color(0xFF292929);
    const secondaryTextColor = Color(0xFF858585);

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFEEEEEE),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Date
          DisplayWidget(
            text: '$day ${order.createdAt.hour.toString().padLeft(2, '0')}:'
                '${order.createdAt.minute.toString().padLeft(2, '0')}',
            color: secondaryTextColor,
          ),

          // Numéro de commande
          DisplayWidget(
            text: shortOrderId(order.orderId),
            color: Theme.of(context).primaryColor,
          ),

          // Client
          DisplayWidget(
            text: order.userViewModel.name,
            color: primaryTextColor,
          ),

          // Établissement
          DisplayWidget(
            text: order.establishmentType.localizationName(context),
            color: serviceColor,
          ),

          // Montant
          DisplayWidget(
            text: currencyFormat.format(order.total),
            color: primaryTextColor,
          ),

          // Statut
          Expanded(
            child: StatusOrderWidget(
              status: order.status,
            ),
          ),
        ],
      ),
    );
  }
}

/*

import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/extension/establishment_type_localization.dart';
import 'package:movegui_admin_panel/methods/functions.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_order_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/status_order_widget.dart';
import 'package:movegui_core/extension/config_type_ui_extension.dart';

class TableDashboardRowWidget<M extends EstablishmentOrderViewModel>
    extends StatelessWidget {
  final M order;

  const TableDashboardRowWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final day = getDay(order.createdAt.weekday, context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).primaryColor),
        ),
        color: order.establishmentType.module.color.withValues(alpha: 0.10),
      ),
      child: Row(
        children: [
         DisplayWidget(
              text: '$day ${order.createdAt.hour}:${order.createdAt.minute}',
              color: order.establishmentType.module.color,
            
          ),

           DisplayWidget(
              text: shortOrderId(order.orderId),
              color: order.establishmentType.module.color,
            
          ),
         DisplayWidget(
              text: order.userViewModel.name,
              color: order.establishmentType.module.color,
            
          ),
        DisplayWidget(
              text: order.establishmentType.localizationName(context),
              color: order.establishmentType.module.color,
            
          ),
          DisplayWidget(
              text: currencyFormat.format(order.total),
              color: order.establishmentType.module.color,
          
          ),
          Expanded(child: StatusOrderWidget(status: order.status)),
        ],
      ),
    );
  }
}
*/