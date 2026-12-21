import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_core/models/types_model.dart';

class ModelPicker<M extends TypesModel> extends StatefulWidget {
  final M? selectedModel;
  final ValueChanged<M?> onSelectedModelChange;
  final List<M>? models;

  const ModelPicker({
    super.key,
    required this.selectedModel,
    required this.onSelectedModelChange,
    required this.models,
  });

  @override
  State<ModelPicker<M>> createState() => ModelPickerState<M>();
}

class ModelPickerState<M extends TypesModel> extends State<ModelPicker<M>> {
  M? _selectedService;
  late List<M> allServiceTypes = [];

  @override
  void initState() {
    super.initState();

    _selectedService = widget.selectedModel;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadServiceTypes();
    });
  }

  @override
  void didUpdateWidget(covariant ModelPicker<M> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedModel?.id != widget.selectedModel?.id) {
      _selectedService = widget.selectedModel;
    }

    if (oldWidget.models != widget.models) {
      _loadServiceTypes();
    }
  }

  Future<void> _loadServiceTypes() async {
    final loadedTypes = widget.models != null && widget.models!.isNotEmpty
        ? widget.models!
        : await AppConstants.getPressingServicesTypes(context);

    if (!mounted) return;

    allServiceTypes = loadedTypes as List<M>;

    final currentSelection = _selectedService;

    if (currentSelection == null ||
        !allServiceTypes.any((service) => service.id == currentSelection.id)) {
      _selectedService = allServiceTypes.isNotEmpty
          ? allServiceTypes.first
          : null;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;

    final matchingServices = allServiceTypes
        .where((service) => service.id == _selectedService?.id)
        .toList();

    final selectedService = matchingServices.length == 1
        ? matchingServices.single
        : allServiceTypes.isNotEmpty
        ? allServiceTypes.first
        : null;

    return DropdownButtonFormField<M>(
      isExpanded: true,

      initialValue: selectedService,

      style: theme.textTheme.bodyMedium?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: theme.colorScheme.onSurface,
      ),

      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        size: 20,
        color: theme.colorScheme.onSurfaceVariant,
      ),

      decoration: InputDecoration(
        labelStyle: theme.textTheme.bodySmall?.copyWith(
          fontSize: 14,
          color: theme.colorScheme.onSurfaceVariant,
        ),

        floatingLabelStyle: TextStyle(color: primaryColor, fontSize: 14),

        prefixIcon: Icon(
          Icons.category_outlined,
          size: 19,
          color: primaryColor,
        ),

        isDense: true,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),

        filled: true,
        fillColor: theme.cardColor,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: theme.dividerColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primaryColor, width: 1.5),
        ),
      ),

      items: allServiceTypes.map((elem) {
        return DropdownMenuItem<M>(
          value: elem,
          child: Text(elem.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        );
      }).toList(),

      onChanged: (value) {
        setState(() {
          _selectedService = value;
        });

        widget.onSelectedModelChange(value);
      },
    );
  }
}

/*
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_core/models/types_model.dart';

class ModelPicker<M extends TypesModel> extends StatefulWidget {
  final M? selectedModel;
  final ValueChanged<M?> onSelectedModelChange;
  final List<M>? models;

  const ModelPicker({
    super.key,
    required this.selectedModel,
    required this.onSelectedModelChange,
    required this.models,
  });

  @override
  State<ModelPicker<M>> createState() => ModelPickerState<M>();
}

class ModelPickerState<M extends TypesModel> extends State<ModelPicker<M>> {
  M? _selectedService;
  late List<M> allServiceTypes = [];

  @override
  void initState() {
    super.initState();
    _selectedService = widget.selectedModel;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadServiceTypes();
    });
  }

  Future<void> _loadServiceTypes() async {
    final loadedTypes = widget.models != null && widget.models!.isNotEmpty
        ? widget.models!
        : await AppConstants.getPressingServicesTypes(context);

    if (!mounted) return;

    allServiceTypes = loadedTypes as List<M>;
    final currentSelection = _selectedService;
    if (currentSelection == null ||
        !allServiceTypes.any((service) => service.id == currentSelection.id)) {
      _selectedService = allServiceTypes.isNotEmpty
          ? allServiceTypes.first
          : null;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final matchingServices = allServiceTypes
        .where((service) => service.id == _selectedService?.id)
        .toList();
    final selectedService = matchingServices.length == 1
        ? matchingServices.single
        : allServiceTypes.isNotEmpty
        ? allServiceTypes.first
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<M>(
          isExpanded: true,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(
              context,
            )!.pressing_services_types_title,
            prefixIcon: const Icon(Icons.category_outlined),
          ),

          initialValue: selectedService,
          items: allServiceTypes.map((elem) {
            return DropdownMenuItem(
              value: elem,
              child: Responsive.isDesktop(context)
                  ? Text(
                      elem.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).primaryColor,
                      ),
                    )
                  : Text(
                      elem.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedService = value);
            widget.onSelectedModelChange.call(value);
          },
        ),
      ],
    );
  }
}
*/
