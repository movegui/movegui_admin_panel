import 'package:material_ui/material_ui.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({
    super.key,
    required this.text,
    required this.color,
    this.textSize = 16,
    this.maxLines = 10,
    this.isTitle = false,
  });
  final String text;
  final Color color;
  final double textSize;
  final bool isTitle;
  final int maxLines;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      style: TextStyle(
        fontSize: textSize,
        color: color,
        overflow: TextOverflow.ellipsis,
        fontWeight: isTitle ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }
}
