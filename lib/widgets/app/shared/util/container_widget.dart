import 'package:material_ui/material_ui.dart';

class ContainerWidget extends StatelessWidget {
  final Widget child;

  const ContainerWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }
}
