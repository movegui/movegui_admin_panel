import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/models/super_markt_model.dart';

class SuperMarktsService extends ModelService<SuperMarktModel> {
  SuperMarktsService({required super.api, required super.fromJson});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_SUPER_MARKETS;
  }

}
