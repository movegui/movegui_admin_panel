import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/viewmodels/module_configuration_item_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/status_chip_widget.dart';

class ModuleConfigurationCard extends StatelessWidget {
  const ModuleConfigurationCard({
    super.key,
    required this.module,
    this.actions,
    this.options,
  });

  final ModuleConfigurationItemModel module;
  final Widget? actions;
  final List<Widget>? options;

  @override
  Widget build(BuildContext context) {
    final bool isActive = module.item.model != null
        ? (module.item.isActive == true && module.item.model?.isActive == true)
        : module.item.isActive == true;

    return Container(
      constraints: const BoxConstraints(minHeight: 170),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  module.item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF172554),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              StatusChip(active: isActive),
            ],
          ),

          // ==========================================
          // DESCRIPTION
          // ==========================================
          if (module.item.description?.isNotEmpty == true) ...[
            Text(
              module.item.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF536078),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: WidgetConstants.sepWidget),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  constraints: const BoxConstraints(minHeight: 46),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9), //const Color(0xFFEAF7FB),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      module.valueLabel,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              actions ??
                  ElevatedButton(
                    onPressed: module.item.isActive == true
                        ? module.onPressed
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: module.item.isActive ?? false
                          ? Theme.of(context).primaryColor
                          : AppColors.disabled,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(module.buttonLabel),
                        const SizedBox(width: 5),
                        const Icon(Icons.arrow_forward, size: 17),
                      ],
                    ),
                  ),
            ],
          ),
          if (options != null && options!.isNotEmpty) ...[
            const SizedBox(height: 12),

            ...options!,
          ],
        ],
      ),
    );
  }
}
