import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/widgets/app/shared/activities_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/shared/business_analytics_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/shared/kpis_content_page.dart';
import 'package:movegui_admin_panel/widgets/app/shared/monitor_content_page.dart';

class DashboardContentPage extends StatelessWidget {
  final double width;
  final DashbordProgressionDataModel stats;
  final DashboardService service;
  final VoidCallback? onShowCreateMenu;

  const DashboardContentPage({
    super.key,
    required this.width,
    required this.stats,
    required this.service,
    this.onShowCreateMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        KpisContentPage(stats: stats),
        const SizedBox(height: WidgetConstants.sepWidget * 0.5),
        BusinessAnalyticsContentPage(stats: stats),
        const SizedBox(height: WidgetConstants.sepWidget * 0.5),
        ActivitiesContentPage(service: service,),
        const SizedBox(height: WidgetConstants.sepWidget * 0.5),
        /*
        MonitorContentPage(onShowCreateMenu: onShowCreateMenu),
        */
      ],
    );
  }
}
