import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/viewmodels/user_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget.dart';
import 'package:movegui_admin_panel/widgets/util/action_tab_widget.dart';
import 'package:movegui_admin_panel/widgets/util/status_widget.dart';

class UserTabRowWidget extends StatelessWidget {
  final UserViewModel viewModel;
  final ValueChanged<UserViewModel> onEdit;
  final ValueChanged<UserViewModel> onDelete;
  final ValueChanged<UserViewModel> onChangeStatus;

  const UserTabRowWidget({
    super.key,
    required this.viewModel,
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
          flex: 14,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: DisplayWidget(
                  text: viewModel.title,
                  textAlign: TextAlign.left,
                ),
              ),

              Expanded(flex: 3, child: DisplayWidget(text: viewModel.email)),

              Expanded(flex: 2, child: DisplayWidget(text: viewModel.phone)),

              Expanded(
                flex: 2,
                child: DisplayWidget(text: viewModel.role.name),
              ),

              Expanded(
                flex: 2,
                child: StatusWidget(
                  isActive: viewModel.model.isActive ?? false,
                  icon: Icons.dry_cleaning_rounded,
                ),
              ),

              Expanded(
                flex: 2,
                child: ActionTabWidget<UserViewModel>(
                  viewModel: viewModel,
                  onEdit: onEdit,
                  onDelete: onDelete,
                  onChangeStatus: onChangeStatus,
                ),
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
                  text: viewModel.title,
                  textAlign: TextAlign.left,
                ),
              ),

              Expanded(flex: 2, child: DisplayWidget(text: viewModel.email)),

              Expanded(
                flex: 2,
                child: DisplayWidget(
                  text: viewModel.phone,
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
