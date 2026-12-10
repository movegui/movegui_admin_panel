import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/recent_activities_panel.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/recent_order_panel.dart';

class ActivitiesContentPage extends StatelessWidget {
  const ActivitiesContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 900 && Responsive.isMobile(context)) {
          return Column(
            children: [
              const RecentOrderPanel(orders: []),
              const SizedBox(height: 16),
              RecentActivitiesPanel(firestore: FirebaseFirestore.instance),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(flex: 6, child: RecentOrderPanel(orders: [])),
            const SizedBox(width: 16),
            Expanded(
              flex: 4,
              child: RecentActivitiesPanel(
                firestore: FirebaseFirestore.instance,
              ),
            ),
          ],
        );
      },
    );
  }
}
