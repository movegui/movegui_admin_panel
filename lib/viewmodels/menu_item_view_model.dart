import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_establishment_permission.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/enum/enum_platform_permission.dart';
import 'package:movegui_core/models/route_model.dart';

class MenuItemViewModel {
  final List<MenuItemViewModel>? subMenus;
  final ModuleItemViewModel viewModel;
  final RouteModel route;
  IconData? icon;

  MenuItemViewModel._({
    required this.route,
    required this.viewModel,
    this.subMenus,
    this.icon,
  });

  bool get hasChildren => subMenus?.isNotEmpty ?? false;

  factory MenuItemViewModel({
    List<MenuItemViewModel>? subMenus,
    IconData? icon,
    required String title,
    required String tooltipText,
    required bool isActive,
    required VoidCallback onTap,
    required String routeName,
    required Set<PlatformPermission> platformPermissions,
    required Set<EstablishmentPermission> establishmentPermissions,
  }) => MenuItemViewModel._(
    route: RouteModel(
      title: title,
      platformPermissions: platformPermissions,
      establishmentPermissions: establishmentPermissions,
      routeName: routeName,
    ),
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: routeName,
      value: routeName,
      moduleType: ModuleType.menu,
      isActive: isActive,
      tooltipText: tooltipText,
      onTap: onTap,
    ),
    subMenus: subMenus,
    icon: icon,
  );
}

/*

class MenuItem  {
  const MenuItem({ 
    required this.title,
    //required this.subtitle
    required this.route,
   });
   final String title;
   final String route;
}


class FooterItem extends StatelessWidget{
  const FooterItem({super.key, 
    required this.title,
    //required this.subtitle
    required this.route,
   });
   final String title;
   final String route;
   

   @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(route);
      },
       child: Card(
        margin: const EdgeInsets.all(6.0),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListTile(title: Text(title)),
        ),
      ),
    );
  }
}
*/
