
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

abstract class IPressingServices  {
  Future<List<LaundryCatalogItemModel>> getAllServices(String id);
    Future<LaundryModel> addServices(
    LaundryModel pressing,
    List<LaundryCatalogItemModel>? services,
  );
    Future<void> deleteServices(
    LaundryModel pressing,
    List<LaundryCatalogItemModel>? services,
  );
 }