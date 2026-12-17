import 'package:material_ui/material_ui.dart';

class FilterWidget extends StatefulWidget {
  final List<String> filters;
  final ValueChanged<String>? onChanged;
  final String? initialFilter;

  const FilterWidget({
    super.key,
    required this.filters,
    this.onChanged,
    this.initialFilter,
  });

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  String? selectedFilter;

  @override
  void initState() {
    super.initState();
    selectedFilter = widget.initialFilter ??
        (widget.filters.isNotEmpty ? widget.filters.first : null);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: widget.filters.map((label) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _buildFilter(label),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFilter(String label) {
    final bool active = selectedFilter == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = label;
        });

        widget.onChanged?.call(label);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: active
              ? Theme.of(context).primaryColor
              : const Color(0xFFF5F5F6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : Colors.black54,
          ),
        ),
      ),
    );
  }
}
