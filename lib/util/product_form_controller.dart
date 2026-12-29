import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/forms_ontrollers/form_controller.dart';
import 'package:movegui_core/models/product_model.dart';

class ProductFormController<M extends ProductModel> extends FormController<M> {
  final name = TextEditingController();
  final nameFocusNode = FocusNode();
  final description = TextEditingController();
  final formKey = GlobalKey<FormState>();
  double price = 0.0;
  String? supplierId;
  bool isAvailable = false;
  String? imageUrl;
  String? category;
  String currency = 'GNF';
  List<String?>? materials;
  String? id;
  DateTime? createdAt;

  void dispose() {
    name.dispose();
  }

  void clear() {
    name.clear();
    description.clear();
    price = 0.0;
    supplierId = null;
    isAvailable = false;
    imageUrl = null;
    category = null;
    currency = 'GNF';
    materials = [];
    id = null;
    createdAt = null;
  }

  @override
  Future<void> setData(M model) async {
    id = model.id;
    name.text = model.name;
    description.text = model.description ?? '';
    createdAt = model.createdAt;
    price = model.price ?? 0.0;
    supplierId = model.supplierId;
    isAvailable = model.isAvailable;
    imageUrl = model.imageUrl;
    category = model.category;
    currency = model.currency;
    materials = model.materials;
  }

  @override
  bool isValid() {
    final currentState = formKey.currentState;
    if (currentState == null) {
      return false;
    }

    if (!currentState.validate()) {
      return false;
    }

    return name.text.isNotEmpty &&
        price >= 0 &&
        imageUrl != null &&
        id != null &&
        createdAt != null;
  }
}
