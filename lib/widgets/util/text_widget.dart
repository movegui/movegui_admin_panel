import 'package:material_ui/material_ui.dart';

// ignore: must_be_immutable
class TextWidget extends StatelessWidget {
  TextWidget({
    super.key,
    required this.text,
    required this.color,
    this.textSize = 16,
    this.maxLines = 10,
    this.isTitle = false,
    required this.height,
    required this.textAlign,
  });
  final String text;
  final Color color;
  final double textSize;
  final double? height;
  final TextAlign textAlign;
  bool isTitle;
  int maxLines = 10;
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
      //   height: height,
      textAlign: textAlign,
    );
  }
}
