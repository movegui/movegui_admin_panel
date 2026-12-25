import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/menu_item_view_model.dart';

class DashboardNavigationBarWidget extends StatefulWidget {
  const DashboardNavigationBarWidget({
    super.key,
    required this.items,
    this.initialIndex = 0,
    this.onSelected,
  });

  final List<MenuItemViewModel> items;
  final int initialIndex;
  final ValueChanged<int>? onSelected;

  @override
  State<DashboardNavigationBarWidget> createState() =>
      _DashboardNavigationBarWidgetState();
}

class _DashboardNavigationBarWidgetState
    extends State<DashboardNavigationBarWidget> {
  late int _selectedIndex;

  static const Color _primaryColor = Color(0xFF8B1720);

  @override
  void initState() {
    super.initState();
    _selectedIndex = _safeIndex(widget.initialIndex);
  }

  int _safeIndex(int index) {
    if (widget.items.isEmpty) return 0;
    return index.clamp(0, widget.items.length - 1);
  }

  @override
  void didUpdateWidget(covariant DashboardNavigationBarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initialIndex != widget.initialIndex) {
      _selectedIndex = _safeIndex(widget.initialIndex);
    } else {
      _selectedIndex = _safeIndex(_selectedIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final primaryColor = isDark ? colorScheme.primary : _primaryColor;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: List.generate(widget.items.length, (index) {
          final isSelected = _selectedIndex == index;

          return Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });

                widget.onSelected?.call(index);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? primaryColor : colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected
                        ? primaryColor
                        : colorScheme.outlineVariant,
                  ),
                ),
                child: Text(
                  widget.items[index].viewModel.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? colorScheme.onPrimary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
