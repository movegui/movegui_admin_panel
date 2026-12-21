import 'package:material_ui/material_ui.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
    required this.hintertext,
    required this.onSearchChanged,
  });
  final String hintertext;
  final ValueChanged<String> onSearchChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onSearchChanged,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 18),
      decoration: InputDecoration(
        hintText: hintertext,

        hintStyle: TextStyle(fontSize: 16, color: Colors.grey.shade500),

        prefixIcon: Icon(
          Icons.search_rounded,
          size: 20,
          color: Theme.of(context).primaryColor,
        ),

        isDense: true,

        constraints: const BoxConstraints(minHeight: 48, maxHeight: 48),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),

        filled: true,
        fillColor: Theme.of(context).cardColor,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Theme.of(context).dividerColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
