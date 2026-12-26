import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

class DefaultSelectionWidget extends StatelessWidget {
  final String? selectedId;
  final String? defaultId;
  final ValueChanged<String?> onDefaultChange;
  final String? title;

  const DefaultSelectionWidget({
    super.key,
    required this.selectedId,
    required this.defaultId,
    required this.onDefaultChange,
    this.title,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title ?? AppLocalizations.of(context)!.standard_address,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            textAlign: TextAlign.left,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: RadioGroup<String>(
            groupValue: defaultId,
            onChanged: onDefaultChange,
            child: Radio<String>(value: selectedId ?? ''),
          ),
        ),
      ],
    );
  }
}
