import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/models/supplier_model.dart';

class SuppliersService extends ModelService<SupplierModel> {
  SuppliersService({required super.api, required super.fromJson});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_SUPPLIERS;
  }

}
