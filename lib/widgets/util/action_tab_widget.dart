import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';

class ActionTabWidget<M extends ModuleItemViewModel> extends StatelessWidget {
  const ActionTabWidget({
    super.key,
    required this.viewModel,
    required this.onEdit,
    required this.onDelete,
    required this.onChangeStatus,
  });
  final M viewModel;
  final ValueChanged<M> onEdit;
  final ValueChanged<M> onDelete;
  final ValueChanged<M> onChangeStatus;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: AppLocalizations.of(context)!.tooltip_btn_update,
          onPressed: () {
            onEdit.call(viewModel);
          },
          icon: const Icon(Icons.edit_outlined, size: 19),
        ),

        SizedBox(width: WidgetConstants.sepWidget * 0.5),

        PopupMenuButton<ServiceAction>(
          tooltip: AppLocalizations.of(context)!.tooltip_more_actions,
          icon: Icon(Icons.more_vert, size: 20),
          onSelected: (action) {
            switch (action) {
              case ServiceAction.edit:
                onEdit.call(viewModel);
                break;

              case ServiceAction.toggleStatus:
                onChangeStatus.call(viewModel);
                break;

              case ServiceAction.delete:
                onDelete.call(viewModel);
                break;
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: ServiceAction.edit,
              child: Row(
                children: [
                  Icon(Icons.edit_outlined, size: 19),
                  SizedBox(width: 12),
                  Text(AppLocalizations.of(context)!.btn_update),
                ],
              ),
            ),

            PopupMenuItem(
              value: ServiceAction.toggleStatus,
              child: Row(
                children: [
                  Icon(
                    (viewModel.model.isActive ?? false)
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 19,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    (viewModel.model.isActive ?? false)
                        ? AppLocalizations.of(context)!.deactif
                        : AppLocalizations.of(context)!.actif,
                  ),
                ],
              ),
            ),

            const PopupMenuDivider(),

            PopupMenuItem(
              value: ServiceAction.delete,
              child: Row(
                children: [
                  Icon(Icons.delete_outline, size: 19, color: Colors.red),
                  SizedBox(width: 12),
                  Text(
                    AppLocalizations.of(context)!.btn_delete,
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

enum ServiceAction { edit, toggleStatus, delete }
