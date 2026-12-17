import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/widgets/app/shared/recent_activities_panel.dart';
import 'package:movegui_admin_panel/widgets/app/shared/recent_order_panel.dart';

class ActivitiesContentPage extends StatelessWidget {
  const ActivitiesContentPage({super.key, required this.service});

  final DashboardService service;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 900 && Responsive.isMobile(context)) {
          return Column(
            children: [
              RecentOrderPanel(),
              const SizedBox(height: 16),
              //   RecentActivitiesPanel(firestore: FirebaseFirestore.instance),

              RecentActivitiesPanel(
                /*
                onActivityTap: (activity) {
                  debugPrint('Activité : ${activity.title}');
                  // Ouvrir le détail de la commande ou du client
                },
                */
                onSeeAll: () {
                  // Naviguer vers la page des activités
                },
              ),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 6,
              child: SizedBox(height: 540, child: RecentOrderPanel()),
            ),
            const SizedBox(width: 6),

            Expanded(
              flex: 4,
              child: SizedBox(
                height: 540,
                child: RecentActivitiesPanel(
/*
                  onActivityTap: (activity) {
                    debugPrint('Activité : ${activity.title}');
                    // Ouvrir le détail de la commande ou du client
                  },
                  */
                  onSeeAll: () {
                    // Naviguer vers la page des activités
                  },
                ),

                /*
                 RecentActivitiesPanel(
                  firestore: FirebaseFirestore.instance,
                ),
                */
              ),
            ),
          ],
        );
      },
    );
  }
}
