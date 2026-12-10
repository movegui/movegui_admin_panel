import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/app_colors.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/providers/auth_provider.dart';
import 'package:movegui_admin_panel/providers/dashboard_menu_provider.dart';
import 'package:movegui_admin_panel/providers/providers.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_admin_panel/widgets/app/menu/menu_item.dart';
import 'package:movegui_admin_panel/widgets/app/menu/menu_item_widget.dart';
import 'package:movegui_admin_panel/widgets/web/app_title_widget.dart';
import 'package:movegui_admin_panel/widgets/web/menu_section_title.dart';
import 'package:movegui_core/enum/enum_user_role.dart';
import 'package:movegui_core/models/user/user_model.dart';

class DashBoardSideMenu extends ConsumerWidget {
  DashBoardSideMenu({super.key});
  final userService = getIt<UserService>();

  void onPress(BuildContext context, WidgetRef ref, String routeName) {
    context.go(routeName);
  }

  Future<UserModel?> loadCurrentUser(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(userProviderState).user;
    if (currentUser != null) {
      return Future.value(currentUser);
    }
    return userService.getCurrentUser(context, ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authRoles);
    final themeState = ref.read(themeProvider);

    return FutureBuilder<UserModel?>(
      future: loadCurrentUser(context, ref),
      builder: (context, userSnapshot) {
        if (userSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userSnapshot.hasError) {
          return Text(
            userSnapshot.error.toString(),
            style: TextStyle(color: AppColors.error),
          );
        }

        final currentUser = userSnapshot.data;

        return authState.when(
          data: (user) {
            if (user == null) {
              return Text(
                AppLocalizations.of(context)!.error_authorization,
                style: TextStyle(color: AppColors.error),
              );
            }

            if (currentUser == null ||
                user.uid != currentUser.id ||
                user.role != currentUser.role.name) {
              return Text(
                AppLocalizations.of(context)!.error_authorization,
                style: TextStyle(color: AppColors.error),
              );
            }

            final allowedRoles = {
              UserRole.Employe.name,
              UserRole.Admin.name,
              UserRole.SuperAdmin.name,
              UserRole.Manager.name,
            };

            if (!allowedRoles.contains(user.role)) {
              return Text(
                AppLocalizations.of(context)!.error_authorization,
                style: TextStyle(color: AppColors.error),
              );
            }

            final menu = MoveGuiDrawer(
              role: currentUser.role,
              onNavigate: (route) {
                if (route.startsWith('/')) context.go(route);
              },
              onLogout: () {
                // ref.read(authRoles.notifier).logout();
                FirebaseAuth.instance.signOut();
                context.go(RouteConstants.LOGIN_ROUTE);
              },
              onThemeChanged: (value) {
                themeState.setDarkTheme(themeValue: value);
              },
            );

            if (Responsive.isDesktop(context)) return menu;

            return Drawer(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              child: menu,
            );
          },
          loading: () => const CircularProgressIndicator(),
          error: (e, _) => Text(e.toString()),
        );
      },
    );
  }

  bool isSuperAdmin(UserModel currentUser, AppUser user) {
    return currentUser.role == UserRole.SuperAdmin &&
        user.role == UserRole.SuperAdmin.name;
  }

  bool isAdmin(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
        }.contains(user.role) &&
        {UserRole.Admin, UserRole.SuperAdmin}.contains(currentUser.role);
  }

  bool isManager(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
          UserRole.Manager.name,
        }.contains(user.role) &&
        {
          UserRole.Admin,
          UserRole.SuperAdmin,
          UserRole.Manager,
        }.contains(currentUser.role);
  }

  bool isEmployee(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
          UserRole.Employe.name,
        }.contains(user.role) &&
        {
          UserRole.Admin,
          UserRole.SuperAdmin,
          UserRole.Employe,
        }.contains(currentUser.role);
  }

  bool isDriver(UserModel currentUser, AppUser user) {
    return {
          UserRole.Admin.name,
          UserRole.SuperAdmin.name,
          UserRole.Employe.name,
          UserRole.Driver.name,
        }.contains(user.role) &&
        {
          UserRole.Admin,
          UserRole.SuperAdmin,
          UserRole.Employe,
          UserRole.Driver,
        }.contains(currentUser.role);
  }
}

class MoveGuiDrawer extends ConsumerWidget {
  final UserRole role;
  final Function(String) onNavigate;
  final VoidCallback? onLogout;
  final ValueChanged<bool>? onThemeChanged;

  const MoveGuiDrawer({
    super.key,
    required this.role,
    required this.onNavigate,
    this.onLogout,
    this.onThemeChanged,
  });

  List<MenuItem> _allMenus(AppLocalizations l10n) => [
    MenuItem(
      title: l10n.dashboard_menu_overview,
      icon: Icons.dashboard_outlined,
      route: RouteConstants.HOME_ROUTE,
      enabled: true,
    ),

    MenuItem(
      title: l10n.dashboard_menu_marketplace,
      icon: Icons.store_outlined,
      enabled: true,
      subMenus: [
        MenuItem(
          title: l10n.dashboard_menu_establishments,
          icon: Icons.business_outlined,
          enabled: true,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_all_establishments,
              icon: Icons.list,
              route: '/establishments',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_pressings,
              icon: Icons.local_laundry_service,
              route: RouteConstants.PRESSING_ROUTE,
              enabled: true,
              subMenus: [
                MenuItem(
                  title: l10n.dashboard_menu_overview,
                  icon: Icons.dashboard_outlined,
                  route: RouteConstants.PRESSING_ROUTE,
                  enabled: true,
                ),
                MenuItem(
                  title: l10n.dashboard_menu_all_pressings,
                  icon: Icons.list,
                  route: RouteConstants.PRESSING_ALL_ROUTE,
                  enabled: true,
                ),
                MenuItem(
                  title: l10n.dashboard_menu_add_pressing,
                  icon: Icons.add,
                  route: RouteConstants.PRESSING_ADD_ROUTE,
                  enabled: true,
                ),

                MenuItem(
                  title: l10n.dashboard_menu_service_types,
                  icon: Icons.design_services_outlined,
                  route: RouteConstants.PRESSING_TYPE_SERVICE_ROUTE,
                  enabled: true,
                ),
                MenuItem(
                  title: l10n.dashboard_menu_orders,
                  icon: Icons.receipt_long_outlined,
                  route: RouteConstants.ORDERS_ROUTE,
                  enabled: false,
                ),
              ],
            ),
            MenuItem(
              title: l10n.dashboard_menu_pharmacies,
              icon: Icons.local_pharmacy_outlined,
              route: '/establishments/pharmacies',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_stores,
              icon: Icons.shopping_bag_outlined,
              route: '/establishments/stores',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_pending,
              icon: Icons.pending_outlined,
              route: '/establishments/pending',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_suspended,
              icon: Icons.block_outlined,
              route: '/establishments/suspended',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_users,
          icon: Icons.people_outline,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_all_users,
              icon: Icons.people,
              route: '/users',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_customers,
              icon: Icons.person_outline,
              route: '/users/customers',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_owners,
              icon: Icons.business_center_outlined,
              route: '/users/owners',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_employees,
              icon: Icons.badge_outlined,
              route: '/users/employees',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_couriers,
              icon: Icons.delivery_dining,
              route: '/users/couriers',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_blocked_users,
              icon: Icons.person_off_outlined,
              route: '/users/blocked',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_orders,
          icon: Icons.receipt_long_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_all_orders,
              icon: Icons.list_alt,
              route: RouteConstants.ORDERS_ROUTE,
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_new_orders,
              icon: Icons.fiber_new,
              route: '/orders/new',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_in_progress,
              icon: Icons.autorenew,
              route: '/orders/processing',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_completed,
              icon: Icons.check_circle_outline,
              route: '/orders/completed',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_cancelled,
              icon: Icons.cancel_outlined,
              route: '/orders/cancelled',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_disputes,
              icon: Icons.report_problem_outlined,
              route: '/orders/disputes',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_delivery_logistics,
          icon: Icons.local_shipping_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_couriers,
              icon: Icons.delivery_dining,
              route: '/logistics/couriers',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_missions,
              icon: Icons.assignment_outlined,
              route: '/logistics/missions',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_active_deliveries,
              icon: Icons.route_outlined,
              route: '/logistics/active',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_delivery_zones,
              icon: Icons.map_outlined,
              route: '/logistics/zones',
              enabled: false,
            ),
          ],
        ),
      ],
    ),

    MenuItem(
      title: l10n.dashboard_menu_business_management,
      icon: Icons.business_center_outlined,
      enabled: false,
      subMenus: [
        MenuItem(
          title: l10n.dashboard_menu_finances,
          icon: Icons.account_balance_wallet_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_financial_overview,
              icon: Icons.analytics_outlined,
              route: '/finance',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_transactions,
              icon: Icons.swap_horiz,
              route: '/finance/transactions',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_payments,
              icon: Icons.payment_outlined,
              route: '/finance/payments',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_commissions,
              icon: Icons.percent,
              route: '/finance/commissions',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_refunds,
              icon: Icons.money_off_outlined,
              route: '/finance/refunds',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_subscriptions_billing,
          icon: Icons.card_membership_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_general_overview,
              icon: Icons.dashboard_outlined,
              route: '/subscriptions',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_offers,
              icon: Icons.sell_outlined,
              route: '/subscriptions/plans',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_active_subscriptions,
              icon: Icons.check_circle_outline,
              route: '/subscriptions/active',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_expired,
              icon: Icons.event_busy_outlined,
              route: '/subscriptions/expired',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_invoices,
              icon: Icons.receipt_outlined,
              route: '/subscriptions/invoices',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_catalog_categories,
          icon: Icons.category_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_business_types,
              icon: Icons.storefront_outlined,
              route: '/catalog/business-types',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_categories,
              icon: Icons.category_outlined,
              route: '/catalog/categories',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_services,
              icon: Icons.design_services_outlined,
              route: '/catalog/services',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_product_categories,
              icon: Icons.inventory_2_outlined,
              route: '/catalog/product-categories',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_products,
              icon: Icons.shopping_bag_outlined,
              route: '/catalog/products',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_promotions_loyalty,
          icon: Icons.loyalty_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_promo_codes,
              icon: Icons.discount_outlined,
              route: '/promotions/codes',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_campaigns,
              icon: Icons.campaign_outlined,
              route: '/promotions/campaigns',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_loyalty_program,
              icon: Icons.stars_outlined,
              route: '/promotions/loyalty',
              enabled: false,
            ),
          ],
        ),
      ],
    ),

    // Pilotage
    MenuItem(
      title: l10n.dashboard_menu_steering,
      icon: Icons.insights_outlined,
      enabled: false,
      subMenus: [
        MenuItem(
          title: l10n.dashboard_menu_analytics_reports,
          icon: Icons.bar_chart_outlined,
          route: '/analytics',
          enabled: false,
        ),
        MenuItem(
          title: l10n.dashboard_menu_geographic_areas,
          icon: Icons.public_outlined,
          route: '/geography',
          enabled: false,
        ),
        MenuItem(
          title: l10n.dashboard_menu_support_claims,
          icon: Icons.support_agent_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_tickets,
              icon: Icons.confirmation_number_outlined,
              route: '/support/tickets',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_claims,
              icon: Icons.report_outlined,
              route: '/support/claims',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_refund_requests,
              icon: Icons.money_off_outlined,
              route: '/support/refunds',
              enabled: false,
            ),
          ],
        ),
        MenuItem(
          title: l10n.dashboard_menu_notifications,
          icon: Icons.notifications_none_outlined,
          enabled: false,
          subMenus: [
            MenuItem(
              title: l10n.dashboard_menu_send_notification,
              icon: Icons.send_outlined,
              route: '/notifications/send',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_templates,
              icon: Icons.description_outlined,
              route: '/notifications/templates',
              enabled: false,
            ),
            MenuItem(
              title: l10n.dashboard_menu_history,
              icon: Icons.history,
              route: '/notifications/history',
              enabled: false,
            ),
          ],
        ),
      ],
    ),

    // Administration
    MenuItem(
      title: l10n.dashboard_menu_administration,
      icon: Icons.admin_panel_settings_outlined,
      enabled: false,
      subMenus: [
        MenuItem(
          title: l10n.dashboard_menu_administrators,
          icon: Icons.manage_accounts_outlined,
          route: '/admin/users',
          enabled: false,
        ),
        MenuItem(
          title: l10n.dashboard_menu_roles_permissions,
          icon: Icons.security_outlined,
          route: '/admin/roles',
          enabled: false,
        ),
        MenuItem(
          title: l10n.dashboard_menu_activity_log,
          icon: Icons.history_outlined,
          route: '/admin/activity',
          enabled: false,
        ),
        MenuItem(
          title: l10n.dashboard_menu_platform_settings,
          icon: Icons.settings_outlined,
          route: '/settings',
          enabled: false,
        ),
      ],
    ),
  ];

  List<MenuItem> _menus(AppLocalizations l10n) =>
      _filterMenus(_allMenus(l10n), _allowedRoutesForRole(role));

  Set<String>? _allowedRoutesForRole(UserRole role) {
    switch (role) {
      case UserRole.Admin:
      case UserRole.SuperAdmin:
        return null;
      case UserRole.Owner:
      case UserRole.Manager:
        return {
          RouteConstants.HOME_ROUTE,
          RouteConstants.PRESSING_ROUTE,
          RouteConstants.PRESSING_ALL_ROUTE,
          //   RouteConstants.PRESSING_ADD_ROUTE,
          RouteConstants.PRESSING_TYPE_SERVICE_ROUTE,
          RouteConstants.ORDERS_ROUTE,
        };
      case UserRole.Employe:
        return {
          RouteConstants.HOME_ROUTE,
          RouteConstants.PRESSING_ROUTE,
          RouteConstants.PRESSING_ALL_ROUTE,
          //    RouteConstants.PRESSING_TYPE_SERVICE_ROUTE,
          RouteConstants.ORDERS_ROUTE,
        };
      case UserRole.User:
      case UserRole.Guest:
      case UserRole.Support:
      case UserRole.Driver:
        return {};
    }
  }

  List<MenuItem> _filterMenus(
    List<MenuItem> items,
    Set<String>? allowedRoutes,
  ) {
    return items
        .map((item) {
          final children = _filterMenus(item.subMenus ?? [], allowedRoutes);
          final routeAllowed =
              item.enabled &&
              item.route != null &&
              (allowedRoutes == null || allowedRoutes.contains(item.route));
          final hasVisibleChildren = children.isNotEmpty;

          if (!item.enabled || (!routeAllowed && !hasVisibleChildren)) {
            return null;
          }

          return MenuItem(
            title: item.title,
            icon: item.icon,
            route: routeAllowed ? item.route : null,
            onTap: item.onTap,
            enabled: routeAllowed || hasVisibleChildren,
            subMenus: children,
          );
        })
        .whereType<MenuItem>()
        .toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(dashboardMenuProvider);
    final menuController = ref.read(dashboardMenuProvider);
    final l10n = AppLocalizations.of(context)!;
    final menuItems = _menus(l10n);
    final currentUser = ref.watch(userProviderState).user;

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final buttonStyle = Theme.of(context).iconButtonTheme.style?.copyWith(
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.hovered)) {
          return AppColors.selectionColor;
        }

        if (states.contains(WidgetState.pressed)) {
          return AppColors.selectionColor;
        }

        return Colors.transparent;
      }),
      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.hovered)) {
          return colorScheme.onPrimary;
        }

        return colorScheme.onSurfaceVariant;
      }),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: menuState.collapsed ? 82.0 : 280.0,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(right: BorderSide(color: theme.dividerColor)),
      ),
      child: Material(
        color: Colors.transparent,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = Responsive.isDesktop(context);
            final isCollapsed =
                isDesktop &&
                (menuState.collapsed || constraints.maxWidth < 180);

            return Column(
              children: [
                // HEADER
                Container(
                  height: 82,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: AppTitleWidget(isCollapse: isCollapsed),
                ),

                Divider(color: theme.dividerColor, height: 1),

                const SizedBox(height: WidgetConstants.sepWidget),

                // MENU PRINCIPAL
                if (!isCollapsed)
                  MenuSectionTitle(title: l10n.menu_principal.toUpperCase()),

                Expanded(
                  child: Scrollbar(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      children: menuItems.map((menu) {
                        return MenuItemWidget(
                          menuItem: menu,
                          isCollapsed: isCollapsed,
                          expandedItems: menuState.expandedItems,
                          expansionKey: menu.title,
                          onExpanded: (key, value) {
                            menuController.setExpanded(key, value);
                          },
                          onNavigate: (menuItem) {
                            final route = menuItem.route;

                            menuController.select(route ?? menuItem.title);

                            if (route != null) {
                              onNavigate(route);
                            }
                          },
                          selected: menuState.selected,
                        );
                      }).toList(),
                    ),
                  ),
                ),

                // PREFERENCES
                if (!isCollapsed) MenuSectionTitle(title: l10n.menu_preferency),

                _preferenceItemWidget(
                  context: context,
                  collapsed: isCollapsed,
                  darkMode: menuState.darkMode,
                  colorScheme: colorScheme,
                  onChanged: (value) {
                    menuController.setDarkMode(value);
                    onThemeChanged?.call(value);
                  },
                ),

                Divider(
                  color: theme.dividerColor,
                  height: 24,
                  indent: 16,
                  endIndent: 16,
                ),

                // PROFIL
                if (currentUser != null)
                  _profileWidget(
                    context: context,
                    collapsed: isCollapsed,
                    currentUser: currentUser,
                    colorScheme: colorScheme,
                    buttonStyle: buttonStyle,
                  ),

                const SizedBox(height: 8),

                isDesktop
                    ? _buildCollapseWidget(
                        context,
                        ref,
                        isCollapsed,
                        menuState,
                        menuController,
                        colorScheme,
                        buttonStyle,
                      )
                    : const SizedBox.shrink(),

                const SizedBox(height: 8),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCollapseWidget(
    BuildContext context,
    WidgetRef ref,
    bool isCollapsed,
    DashboardMenuState menuState,
    DashboardMenuState menuController,
    ColorScheme colorScheme,
    ButtonStyle? buttonStyle,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 8 : 16),
      child: Align(
        alignment: Alignment.center,

        child: IconButton(
          tooltip: isCollapsed
              ? AppLocalizations.of(context)!.tooltip_btn_menu_colapse_yes
              : AppLocalizations.of(context)!.tooltip_btn_menu_colapse_no,
          onPressed: () {
            menuController.setCollapsed(!menuState.collapsed);
          },
          style:
              buttonStyle ??
              IconButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
                backgroundColor: Colors.transparent,
              ),

          /*
           Theme.of(context).iconButtonTheme.style?.copyWith(
            backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.hovered)) {
                return AppColors.selectionColor;
              }

              if (states.contains(WidgetState.pressed)) {
                return AppColors.selectionColor;
              }

              return Colors.transparent;
            }),
            foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.hovered)) {
                return colorScheme.onPrimary;
              }

              return colorScheme.onSurfaceVariant;
            }),
          ),
          */
          icon: Icon(
            isCollapsed
                ? Icons.keyboard_double_arrow_right_rounded
                : Icons.keyboard_double_arrow_left_rounded,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget _preferenceItemWidget({
    required BuildContext context,
    required bool collapsed,
    required bool darkMode,
    required ValueChanged<bool> onChanged,
    ColorScheme? colorScheme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        leading: Icon(
          darkMode ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
          size: 20,
          color: colorScheme?.onSurfaceVariant ?? Colors.transparent,
        ),
        title: collapsed
            ? null
            : Text(
                AppLocalizations.of(context)!.dark_mode_title,
                style: TextStyle(
                  color: colorScheme?.onSurfaceVariant ?? Colors.transparent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
        trailing: collapsed
            ? null
            : Switch(
                value: darkMode,
                onChanged: onChanged,
                activeThumbColor: Colors.white,
                activeTrackColor: AppColors.burgundy,
                inactiveThumbColor:
                    colorScheme?.onSurfaceVariant ?? Colors.transparent,
                inactiveTrackColor:
                    colorScheme?.surfaceContainerHighest ?? Colors.transparent,
                trackOutlineColor: WidgetStatePropertyAll(
                  colorScheme?.outlineVariant ?? Colors.transparent,
                ),
                trackOutlineWidth: const WidgetStatePropertyAll(1),
              ),
      ),
    );
  }

  Widget _profileWidget({
    required BuildContext context,
    required bool collapsed,
    required UserModel currentUser,
    ColorScheme? colorScheme,
    ButtonStyle? buttonStyle,
  }) {
    final displayName = (currentUser.personModel?.name.isNotEmpty ?? false)
        ? currentUser.personModel!.name
        : currentUser.name.isNotEmpty
        ? currentUser.name
        : currentUser.role.name;

    final contact =
        currentUser.personModel?.email ??
        currentUser.personModel?.phone ??
        'Email non disponible';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListTile(
        dense: true,

        contentPadding: const EdgeInsets.symmetric(horizontal: 6),

        leading: CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.burgundy.withValues(alpha: 0.10),
          child: Icon(
            Icons.person_outline,
            color: colorScheme?.onSurface ?? Colors.transparent,
            size: 19,
          ),
        ),

        title: collapsed
            ? null
            : Text(
                displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colorScheme?.onSurface ?? Colors.transparent,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),

        subtitle: collapsed
            ? null
            : Text(
                contact,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colorScheme?.onSurfaceVariant ?? Colors.transparent,
                  fontSize: 10,
                ),
              ),

        trailing: collapsed
            ? null
            : IconButton(
                tooltip: AppLocalizations.of(context)!.profile_menu_logout,
                onPressed: onLogout,
                style:
                    buttonStyle ??
                    IconButton.styleFrom(
                      foregroundColor: Theme.of(
                        context,
                      ).colorScheme.onSurfaceVariant,
                      backgroundColor: Colors.transparent,
                    ),

                /*
                 Theme.of(context).iconButtonTheme.style?.copyWith(
                  backgroundColor: WidgetStateProperty.resolveWith<Color>((
                    states,
                  ) {
                    if (states.contains(WidgetState.hovered)) {
                      return AppColors.selectionColor;
                    }

                    if (states.contains(WidgetState.pressed)) {
                      return AppColors.selectionColor;
                    }

                    return Colors.transparent;
                  }),
                  foregroundColor: WidgetStateProperty.resolveWith<Color>((
                    states,
                  ) {
                    if (states.contains(WidgetState.hovered)) {
                      return colorScheme?.onPrimary ?? Colors.transparent;
                    }

                    return colorScheme?.onSurfaceVariant ?? Colors.transparent;
                  }),
                ),
                */
                icon: Icon(Icons.logout_rounded),
              ),
      ),
    );
  }
}
