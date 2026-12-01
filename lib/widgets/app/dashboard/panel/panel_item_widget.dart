import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';

class PanelItemWidget extends StatelessWidget {
  final ModuleItemViewModel moduleItem;

  const PanelItemWidget({super.key, required this.moduleItem});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(width: 12, height: 12),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            moduleItem.title.isEmpty ? moduleItem.model.name : moduleItem.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: moduleItem.model.isActive == true
                  ? Theme.of(context).colorScheme.primary
                  : AppColors.disabled,
            ),
          ),
        ),
        Text(
          moduleItem.value ?? '',
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
        ),
      ],
    );
  }
}
