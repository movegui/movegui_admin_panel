import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/viewmodels/model_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/model_view_picker.dart';
import 'package:movegui_core/models/model.dart';

enum BusinessAnalyticsPickerPeriod {
  today,
  yesterday,
  last7Days,
  last30Days,
  last90Days,
}

class BusinessAnalyticsPickerWidget extends StatelessWidget {
  final ValueChanged<ModelViewModel?> onPeriodChanged;
  final IconData? prefix;
  final double? fontsize;
  final ModelViewModel? defaultViewModel;

  const BusinessAnalyticsPickerWidget({
    super.key,
    required this.onPeriodChanged,
    this.prefix,
    this.fontsize,
    this.defaultViewModel,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      ModelViewModel(
        title: AppLocalizations.of(context)!.today_title,
        model: Model(
          id: BusinessAnalyticsPickerPeriod.today.name,
          name: 'today_title',
          createdAt: DateTime.now(),
        ),
        enabled: true,
        routeName: '',
      ),
      ModelViewModel(
        title: AppLocalizations.of(context)!.yesterday,
        model: Model(
          id: BusinessAnalyticsPickerPeriod.yesterday.name,
          name: 'yesterday_title',
          createdAt: DateTime.now(),
        ),
        enabled: true,
        routeName: '',
      ),
      ModelViewModel(
        title: AppLocalizations.of(context)!.last_7_days,
        model: Model(
          id: BusinessAnalyticsPickerPeriod.last7Days.name,
          name: 'last7days_title',
          createdAt: DateTime.now(),
        ),
        enabled: true,
        routeName: '',
      ),
      ModelViewModel(
        title: AppLocalizations.of(context)!.last_30_days,
        model: Model(
          id: BusinessAnalyticsPickerPeriod.last30Days.name,
          name: 'last30days_title',
          createdAt: DateTime.now(),
        ),
        enabled: true,
        routeName: '',
      ),
      ModelViewModel(
        title: AppLocalizations.of(context)!.last_90_days,
        model: Model(
          id: BusinessAnalyticsPickerPeriod.last90Days.name,
          name: 'last90days_title',
          createdAt: DateTime.now(),
        ),
        enabled: true,
        routeName: '',
      ),
    ];
    return ModelViewPicker<Model, ModelViewModel>(
      defaultSelected: defaultViewModel ?? items[0],
      onSelectedModelChange: (ModelViewModel? value) {
        onPeriodChanged.call(value);
      },
      items: items,
      labelText: AppLocalizations.of(context)!.period_title,
      fontsize: fontsize,
      prefix: Icons.date_range_outlined,
    );
  }
}
