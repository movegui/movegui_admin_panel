import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/models/adress_model.dart';

class AddressProvider extends ChangeNotifier {
  AdressModel? _address;

  AdressModel? get address => _address;

  void setAddress(AdressModel address) {
    _address = address;
    notifyListeners();
  }

  void clearAdress() {
    _address = null;
    notifyListeners();
  }
}
