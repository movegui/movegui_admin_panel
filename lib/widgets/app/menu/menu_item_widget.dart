import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/error/message_widget.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/menu_item_view_model.dart';

class MenuItemWidget extends StatelessWidget {
  const MenuItemWidget({
    super.key,
    required this.menuItem,
    required this.isCollapsed,
    required this.expandedItems,
    required this.expansionKey,
    required this.onExpanded,
    required this.onNavigate,
    required this.selected,
    this.depth = 0,
  });

  final MenuItemViewModel menuItem;
  final bool isCollapsed;
  final Map<String, bool> expandedItems;
  final String expansionKey;
  final void Function(String key, bool value) onExpanded;
  final ValueChanged<MenuItemViewModel> onNavigate;
  final String selected;
  final int depth;

  bool get isExpanded => expandedItems[expansionKey] ?? false;

  // bool get isSelected => _containsSelected(menuItem);

  bool get isSelected =>
      selected == menuItem.route.routeName ||
      selected.toLowerCase() == menuItem.viewModel.title.toLowerCase();

  /*

  bool _containsSelected(MenuItem item) {
    if (selected == item.route ||
        selected.toLowerCase() == item.title.toLowerCase()) {
      return true;
    }
    

    return item.subMenus?.any(_containsSelected) ?? false;
  }
  */

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final foregroundColor = isSelected
        ? AppColors.burgundy
        : colorScheme.onSurfaceVariant;

    final disabledColor = colorScheme.onSurface.withValues(alpha: 0.35);

    final selectedBackground = AppColors.burgundy.withValues(alpha: 0.10);

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(bottom: 4),

          child: Material(
            color: isSelected ? selectedBackground : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            clipBehavior: Clip.antiAlias,

            child: Row(
              children: [
                // Accent vertical de l'élément sélectionné
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 3,
                  height: 38,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.burgundy : Colors.transparent,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(3),
                      bottomRight: Radius.circular(3),
                    ),
                  ),
                ),

                Expanded(
                  child: ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: isCollapsed ? 9 : 11,
                      vertical: 3,
                    ),

                    leading: Icon(
                      menuItem.icon,
                      size: 21,
                      color: menuItem.viewModel.enabled
                          ? foregroundColor
                          : disabledColor,
                    ),

                    title: isCollapsed
                        ? null
                        : Text(
                            menuItem.viewModel.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: menuItem.viewModel.enabled
                                  ? foregroundColor
                                  : disabledColor,
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),

                    trailing: !isCollapsed && menuItem.hasChildren
                        ? Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_down_rounded
                                : Icons.chevron_right_rounded,
                            color: menuItem.viewModel.enabled
                                ? foregroundColor
                                : disabledColor,
                            size: 20,
                          )
                        : null,

                    // Logique conservée exactement.
                    onTap: () async {
                      if (!menuItem.viewModel.enabled) {
                        await notImplemented(context);
                        return;
                      }

                      if (menuItem.hasChildren && !isCollapsed) {
                        onExpanded(expansionKey, !isExpanded);
                      } else {
                        menuItem.viewModel.onTap?.call();
                        onNavigate(menuItem);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // SUBMENUS
        if (!isCollapsed && menuItem.hasChildren)
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            child: isExpanded
                ? Column(
                    children: menuItem.subMenus!.map((child) {
                      return Padding(
                        padding: EdgeInsets.only(left: depth == 0 ? 18 : 12),
                        child: MenuItemWidget(
                          menuItem: child,
                          isCollapsed: false,
                          expandedItems: expandedItems,
                          expansionKey:
                              '$expansionKey/${child.viewModel.title}',
                          onExpanded: onExpanded,
                          onNavigate: onNavigate,
                          selected: selected,
                          depth: depth + 1,
                        ),
                      );
                    }).toList(),
                  )
                : const SizedBox.shrink(),
          ),
      ],
    );
  }

  Future<dynamic> notImplemented(BuildContext context) {
    return MessageWidget.errorMessage(
      context,
      AppLocalizations.of(context)!.deactivate_button_title,
      AppLocalizations.of(context)!.deactivate_button_message,
      const Icon(Icons.error, color: AppColors.error),
      FlushbarPosition.TOP,
    );
  }
}

/*

class MenuItemWidget extends StatelessWidget {
  const MenuItemWidget({
    super.key,
    required this.menuItem,
    required this.isCollapsed,
    required this.expandedItems,
    required this.expansionKey,
    required this.onExpanded,
    required this.onNavigate,
    required this.selected,
    this.depth = 0,
  });

  final MenuItem menuItem;
  final bool isCollapsed;
  final Map<String, bool> expandedItems;
  final String expansionKey;
  final void Function(String key, bool value) onExpanded;
  final ValueChanged<MenuItem> onNavigate;
  final String selected;
  final int depth;

  bool get isExpanded => expandedItems[expansionKey] ?? false;
  bool get isSelected => _containsSelected(menuItem);

  bool _containsSelected(MenuItem item) {
    if (selected == item.route ||
        selected.toLowerCase() == item.title.toLowerCase()) {
      return true;
    }
    return item.subMenus?.any(_containsSelected) ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(bottom: 4),

          child: Material(
            color: isSelected ? AppColors.selectedColor : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            clipBehavior: Clip.antiAlias,

            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 3,
                  height: 38,
                  color: isSelected ? Colors.white : Colors.transparent,
                ),

                Expanded(
                  child: ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: isCollapsed ? 9 : 11,
                      vertical: 3,
                    ),

                    leading: Icon(
                      menuItem.icon,
                      color: menuItem.enabled ? Colors.white : Colors.grey,
                    ),

                    title: isCollapsed
                        ? null
                        : Text(
                            menuItem.title,
                            style: TextStyle(
                              color: menuItem.enabled
                                  ? Colors.white
                                  : Colors.grey,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                    trailing: !isCollapsed && menuItem.hasChildren
                        ? Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_down
                                : Icons.chevron_right,
                            color: menuItem.enabled
                                ? Colors.white
                                : Colors.grey,
                            size: 20,
                          )
                        : null,

                    onTap: () async {
                      if (!menuItem.enabled) {
                        await notImplemented(context);
                        return;
                      }

                      if (menuItem.hasChildren && !isCollapsed) {
                        onExpanded(expansionKey, !isExpanded);
                      } else {
                        menuItem.onTap?.call();
                        onNavigate(menuItem);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // SUBMENUS
        if (!isCollapsed && menuItem.hasChildren)
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            child: isExpanded
                ? Column(
                    children: menuItem.subMenus!.map((child) {
                      return Padding(
                        padding: EdgeInsets.only(left: depth == 0 ? 18 : 12),
                        child: MenuItemWidget(
                          menuItem: child,
                          isCollapsed: false,
                          expandedItems: expandedItems,
                          expansionKey: '$expansionKey/${child.title}',
                          onExpanded: onExpanded,
                          onNavigate: onNavigate,
                          selected: selected,
                          depth: depth + 1,
                        ),
                      );
                    }).toList(),
                  )
                : const SizedBox.shrink(),
          ),
      ],
    );
  }

  Future<dynamic> notImplemented(BuildContext context) {
    return MessageWidget.errorMessage(
      context,
      AppLocalizations.of(context)!.deactivate_button_title,
      AppLocalizations.of(context)!.deactivate_button_message,
      Icon(Icons.error, color: AppColors.error),
      FlushbarPosition.TOP,
    );
  }
}
*/
