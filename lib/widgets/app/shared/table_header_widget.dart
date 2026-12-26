import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/tab_header_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/util/display_widget_title.dart';

class TableHeaderWidget extends StatelessWidget {
  final List<TabHeaderViewModel> headerNames;

  const TableHeaderWidget({super.key, required this.headerNames});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          ...headerNames.map(
            (header) => DisplayWidgetTitle(
              text: header.name,
              flex: header.flex ?? 1,
              textAlign: header.textAlign,
            ),
          ),
        ],
      ),
    );
  }
}
