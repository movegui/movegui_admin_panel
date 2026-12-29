import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/models/address_model.dart';

class AddressProvider extends ChangeNotifier {
  AddressModel? _address;

  AddressModel? get address => _address;

  void setAddress(AddressModel address) {
    _address = address;
    notifyListeners();
  }

  void clearAdress() {
    _address = null;
    notifyListeners();
  }
}
