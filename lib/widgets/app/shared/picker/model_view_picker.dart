import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_core/models/model.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class ModelViewPicker<M extends Model, VM extends ViewModels<M>>
    extends StatefulWidget {
  final VM defaultSelected;
  final ValueChanged<VM?> onSelectedModelChange;
  final List<VM> items;
  final String labelText;
  final IconData? prefix;
  final double? fontsize;

  const ModelViewPicker({
    super.key,
    required this.defaultSelected,
    required this.onSelectedModelChange,
    required this.items,
    required this.labelText,
    this.prefix,
    this.fontsize,
  });

  @override
  State<ModelViewPicker<M, VM>> createState() => ModelPickerState<M, VM>();
}

class ModelPickerState<M extends Model, VM extends ViewModels<M>>
    extends State<ModelViewPicker<M, VM>> {
  late VM? _selectedModel;

  @override
  void initState() {
    _selectedModel = widget.defaultSelected;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<VM>(
          isExpanded: true,
          decoration: InputDecoration(
            labelText: widget.labelText,
            prefixIcon: Icon(widget.prefix ?? Icons.category_outlined),
          ),

          initialValue: _selectedModel,
          items: widget.items.map((elem) {
            return DropdownMenuItem(
              value: elem,
              child: Responsive.isDesktop(context)
                  ? Text(
                      elem.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontSize: widget.fontsize,
                      ),
                    )
                  : Text(
                      elem.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedModel = value);
            widget.onSelectedModelChange.call(value);
          },
        ),
      ],
    );
  }
}
