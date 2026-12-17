import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/super_markt_model.dart';

class SuperMarktsService extends ModelService<SuperMarktModel> {
  SuperMarktsService({required super.api, required super.seedService});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_SUPER_MARKETS;
  }

  @override
  SuperMarktModel Function(Map<String, dynamic> json) get fromJson =>
      SuperMarktModel.fromJson;
}
