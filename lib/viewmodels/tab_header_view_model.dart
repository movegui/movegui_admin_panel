import 'package:cupertino_ui/cupertino_ui.dart';

class TabHeaderViewModel {
  final String name;
  int? flex;
  TextAlign? textAlign;

  TabHeaderViewModel({
    required this.name,
    this.flex = 1,
    this.textAlign = TextAlign.center,
  });
}
