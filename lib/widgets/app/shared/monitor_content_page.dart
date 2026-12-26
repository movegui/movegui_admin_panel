import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/alerts_panel.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/link_panel.dart';

class MonitorContentPage extends StatelessWidget {
  const MonitorContentPage({super.key, this.onShowCreateMenu});
  final VoidCallback? onShowCreateMenu;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 900) {
          return Column(
            children: [
              const AlertsPanel(modules: []),
              const SizedBox(height: 16),
              LinkPanel(onShowCreateMenu: onShowCreateMenu),
            ],
          );
        }

        return Row(
          children: [
            const Expanded(child: AlertsPanel(modules: [])),
            const SizedBox(width: 16),
            Expanded(child: LinkPanel(onShowCreateMenu: onShowCreateMenu)),
          ],
        );
      },
    );
  }
}
