import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';

class PageContainer extends StatelessWidget {
  final Widget child;

  const PageContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double padding = Responsive.isMobile(context) ? 4 : 8;
        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: child,
        );
      },
    );
  }
}
