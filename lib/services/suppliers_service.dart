import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/supplier_model.dart';

class SuppliersService extends ModelService<SupplierModel> {
  SuppliersService({required super.api, required super.seedService});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_SUPPLIERS;
  }

  @override
  SupplierModel Function(Map<String, dynamic> json) get fromJson =>
      SupplierModel.fromJson;
}
