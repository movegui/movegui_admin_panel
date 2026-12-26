import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';

class PanelItemWidget extends StatelessWidget {
  final ModuleItemViewModel viewModel;
  final Color? color;
  const PanelItemWidget({super.key, required this.viewModel, this.color});
  @override
  Widget build(BuildContext context) {
    final usedColor = viewModel.model.isActive == true
        ? color ?? Theme.of(context).colorScheme.primary
        : AppColors.disabled;

    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: usedColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            viewModel.title.isEmpty ? viewModel.model.name : viewModel.title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: usedColor,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: usedColor.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            viewModel.value ?? '',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: usedColor,
            ),
          ),
        ),
      ],
    );
  }
}
