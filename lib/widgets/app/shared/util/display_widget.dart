import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/responsive.dart';

class DisplayWidget extends StatelessWidget {
  final String? text;
  final TextAlign? textAlign;
  final double? fontSize;
  final FontWeight? fontWeight;
  final int flex;
  final Color? color;

  const DisplayWidget({
    super.key,
    required this.text,
    this.textAlign = TextAlign.center,
    this.fontSize,
    this.fontWeight,
    this.flex = 1,
    this.color,
  });
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final textStyle = Responsive.isDesktop(context)
        ? textTheme.bodyMedium
        : textTheme.bodySmall;

    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Text(
          text ?? '',
          textAlign: textAlign,
          style: textStyle?.copyWith(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: color,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
