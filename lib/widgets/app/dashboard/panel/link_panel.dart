import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/empty_panel.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/panel_item_name.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/models/dashboard/module_item.dart';

class LinkPanel extends StatelessWidget {
  final List<ModuleItem>? items;
  final VoidCallback? onShowCreateMenu;

  const LinkPanel({super.key, this.items, this.onShowCreateMenu});

  @override
  Widget build(BuildContext context) {
    final modules =
        items ??
        [
          ModuleItem(
            name: 'Ajouter un établissement',
            /*
        color: AppColors.burgundy,
        onTap: () => onShowCreateMenu?.call(),
        value: '',
           icon: Icons.business,
           */
            id: '',
            createdAt: DateTime.now(),
            description: '',
            isActive: true,
            type: ModuleType.laundry,
          ),
          ModuleItem(
            name: 'Gérer les utilisateurs',
            /*
        color: Colors.blue,
        onTap: () => onShowCreateMenu?.call(),
        value: '',
          icon: Icons.people,
          */
            id: '',
            createdAt: DateTime.now(),
            description: '',
            isActive: false,
            type: ModuleType.laundry,
          ),
          ModuleItem(
            name: 'Configurer la livraison',
            /*
        color: Colors.green,
        onTap: () => onShowCreateMenu?.call(),
        value: '',
           icon: Icons.local_shipping,
           */
            id: '',
            createdAt: DateTime.now(),
            description: '',
            isActive: false,
            type: ModuleType.laundry,
          ),
          ModuleItem(
            name: 'Voir les rapports',
            /*
            color: Colors.purple,
            onTap: () => onShowCreateMenu?.call(),
            value: '',
              icon: Icons.bar_chart,
              */
            id: '',
            createdAt: DateTime.now(),
            description: '',
            isActive: false,
            type: ModuleType.laundry,
          ),
        ];

    if (modules.isEmpty) {
      return Card(
        child: EmptyPanel(
          icon: Icons.query_stats_rounded,
          title: 'Aucun Lien',
          subtitle: 'Il n\'y a pas de liens à afficher.',
        ),
      );
    }

    return DashBordCards(
      title: 'Liens rapides',
      icon: Icons.bolt,
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: modules
            .map((module) => PanelItemName(moduleItem: module))
            .toList(),
      ),
    );
  }
}
