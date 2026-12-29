import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/util/menu_tile.dart';
import 'package:movegui_admin_panel/viewmodels/model_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/shared/navigation_bar_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/business_analytics_picker_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/page_container.dart';
import 'package:movegui_core/consts/widget_constants.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({
    this.menus,
    this.title,
    this.subtitle,
    this.buttonText,
    this.actions,
    this.pageContent,
    this.onPress,
    this.navigationBar,
    super.key,
    required this.stats,
    required this.service,
  });
  final DashbordProgressionDataModel stats;
  final DashboardService service;
  final List<MenuTile>? menus;
  final String? title;
  final String? subtitle;
  final String? buttonText;
  final List<Widget>? actions;
  final Widget? pageContent;
  final VoidCallback? onPress;
  final Widget? navigationBar;

  void _showCreateMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children:
                  menus ??
                  [
                    MenuTile(
                      title: AppLocalizations.of(context)!.btn_add_pressing,
                      icon: Icon(Icons.dry_cleaning),
                      enabled: true,
                      routeName: RouteConstants.PRESSING_ADD_ROUTE,
                    ),

                    MenuTile(
                      title: AppLocalizations.of(
                        context,
                      )!.restaurant_add_bar_title,
                      icon: Icon(Icons.restaurant),
                      enabled: false,
                      routeName: RouteConstants.RESTAURANT_ROUTE,
                    ),
                  ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {},
      child: Column(
        children: [
          DashboardHeader(
            title:
                title ?? AppLocalizations.of(context)!.dashbord_movegui_title,
            subtitle:
                subtitle ??
                AppLocalizations.of(context)!.dashbord_movegui_sub_title,
            onPressed: () async {
              if (onPress != null) {
                onPress!();
              } else {
                _showCreateMenu(context);
              }
            },
            buttonText: buttonText,
            actions:
                actions ??
                [
                  SizedBox(
                    width: 200,
                    height: WidgetConstants.dahboardButtonHeight,
                    child: BusinessAnalyticsPickerWidget(
                      onPeriodChanged: (ModelViewModel? value) {
                        //    print('value change');
                      },
                    ),
                  ),
                ],
          ),

          const SizedBox(height: WidgetConstants.sepWidget * 0.5),
          navigationBar ?? NavigationBarWidget(),
          const SizedBox(height: WidgetConstants.sepWidget * 0.5),
          Expanded(
            child: PageContainer(
              child:
                  pageContent ??
                  DashboardContentPage(
                    stats: stats,
                    onShowCreateMenu: () => _showCreateMenu(context),
                    service: service,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
