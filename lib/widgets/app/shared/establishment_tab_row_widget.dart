import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/extension/adress_type_localization.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_view_model.dart';
import 'package:movegui_admin_panel/widgets/util/action_tab_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget.dart';
import 'package:movegui_admin_panel/widgets/util/status_widget.dart';

class EstablishmentTabRowWidget<M extends EstablishmentViewModel>
    extends StatelessWidget {
  final M establishment;
  final ValueChanged<M> onEdit;
  final ValueChanged<M> onDelete;
  final ValueChanged<M> onChangeStatus;

  const EstablishmentTabRowWidget({
    super.key,
    required this.establishment,
    required this.onEdit,
    required this.onDelete,
    required this.onChangeStatus,
  });

  @override
  Widget build(BuildContext context) {
    final adress =
        '${establishment.adress} - ${establishment.adressType.localizationName(context)}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.12)),
        ),
      ),
      child: Responsive.isDesktop(context)
          ? buildDesktop(context, adress)
          : buildMobile(context),
    );
  }

  Widget buildDesktop(BuildContext context, String adress) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: DisplayWidget(
            text: establishment.title,
            textAlign: TextAlign.left,
          ),
        ),

        Expanded(flex: 3, child: DisplayWidget(text: adress)),
        Expanded(flex: 2, child: DisplayWidget(text: establishment.phone)),
        Expanded(flex: 2, child: DisplayWidget(text: establishment.locality)),
        Expanded(
          flex: 2,
          child: StatusWidget(isActive: establishment.model.isActive ?? false),
        ),

        Expanded(
          flex: 2,
          child: Center(
            child: ActionTabWidget<M>(
              viewModel: establishment,
              onEdit: onEdit,
              onDelete: onDelete,
              onChangeStatus: onChangeStatus,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildMobile(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: DisplayWidget(
                  text: establishment.title,
                  textAlign: TextAlign.left,
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: establishment.phone.isEmpty
                      ? establishment.email.isEmpty
                            ? 'No Info'
                            : establishment.email
                      : establishment.phone,
                ),
              ),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: establishment.locality,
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
