import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/widgets/app/shared/filter_widget.dart';
import 'package:movegui_admin_panel/widgets/util/search_filter_row.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';

enum PressingStatusFilter { all, active, inactive }

class EstablishmentToolBarWidget extends StatelessWidget {
  final String searchQuery;
  final PressingStatusFilter selectedStatus;
  final int totalCount;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<PressingStatusFilter> onStatusChanged;
  final EstablishmentType type;

  const EstablishmentToolBarWidget({
    super.key,
    required this.searchQuery,
    required this.selectedStatus,
    required this.totalCount,
    required this.onSearchChanged,
    required this.onStatusChanged,
    required this.type,
  });

  static const Color primaryColor = Color(0xFF8F151B);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 750;

          if (isCompact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSearchField(context),
                const SizedBox(height: 12),
                _buildCounter(),
              ],
            );
          }

          return Row(
            children: [
              Expanded(flex: 4, child: _buildSearchField(context)),
              const SizedBox(width: 10),
              _buildCounter(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return SearchFilterRow(
      hintText: AppLocalizations.of(
        context,
      )!.pressing_service_search_hinterText,
      onSearchChanged: onSearchChanged,
      filter: FilterWidget(
        filters: [
          AppLocalizations.of(context)!.all_m,
          AppLocalizations.of(
            context,
          )!.static_module_item_pressing_actifs_title,
          AppLocalizations.of(
            context,
          )!.static_module_item_pressing_inactifs_title,
        ],
        onChanged: (value) {
          if (value == AppLocalizations.of(context)!.all_m) {
            onStatusChanged(PressingStatusFilter.all);
          } else if (value ==
              AppLocalizations.of(
                context,
              )!.static_module_item_pressing_actifs_title) {
            onStatusChanged(PressingStatusFilter.active);
          } else if (value ==
              AppLocalizations.of(
                context,
              )!.static_module_item_pressing_inactifs_title) {
            onStatusChanged(PressingStatusFilter.inactive);
          }
        },
      ),
    );
  }

  Widget _buildCounter() {
    return Text(
      '$totalCount ${type.name} ${totalCount > 1 ? 's' : ''}',
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
    );
  }
}
