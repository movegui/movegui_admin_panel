import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget.dart';
import 'package:movegui_admin_panel/widgets/util/status_widget.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';

class PressingServiceTabRowWidget extends StatelessWidget {
  final LaundryCatalogItemModel service;
  final ValueChanged<LaundryCatalogItemModel> onEdit;
  final ValueChanged<LaundryCatalogItemModel> onDelete;
  final ValueChanged<LaundryCatalogItemModel> onChangeStatus;

  const PressingServiceTabRowWidget({
    super.key,
    required this.service,
    required this.onEdit,
    required this.onDelete,
    required this.onChangeStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.12)),
        ),
      ),
      child: Responsive.isDesktop(context)
          ? buildDesktop(context)
          : buildMobile(context),
    );
  }

  Widget buildDesktop(BuildContext context) {
    return Row(
      children: [
        // SERVICE
        Expanded(
          flex: 12,
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: DisplayWidget(
                  text: '', // service.product.name ?? '',
                  textAlign: TextAlign.left,
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: service.basePrice?.toString() ?? '0.0',
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: service.serviceType.pricingType?.name ?? '',
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: service.estimatedDuration?.inHours.toString() ?? '0',
                ),
              ),

              Expanded(
                flex: 2,
                child: StatusWidget(
                  isActive: service.isActive ?? false,
                  icon: Icons.dry_cleaning_rounded,
                ),
              ),

              Expanded(
                flex: 2,
                child: Text('to korrigieren'),

                /*
                 ActionTabWidget<LaundryCatalogItemModel>(
                  model: service,
                  onEdit: onEdit,
                  onDelete: onDelete,
                  onChangeStatus: onChangeStatus,
                ),
                */
              ),
            ],
          ),
        ),

        // PRIX
      ],
    );
  }

  Widget buildMobile(BuildContext context) {
    return Row(
      children: [
        // SERVICE
        Expanded(
          flex: 12,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: DisplayWidget(
                  text: '', //service.product.name ?? '',
                  textAlign: TextAlign.left,
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: service.basePrice?.toString() ?? '0.0',
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: service.isActive == true ? ' Actif ' : 'Désactif',
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ),

        // PRIX
      ],
    );
  }
}
