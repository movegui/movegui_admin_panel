import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget_title.dart';

class TableHeaderWidget extends StatelessWidget {
  final List<String> headerNames;

  const TableHeaderWidget({super.key, required this.headerNames});

  static const TextStyle _headerStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: Color(0xFF64748B),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          ...headerNames.map(
            (header) =>
                DisplayWidgetTitle(text: header),
          ),
        ],
      ),
    );
  }
}
