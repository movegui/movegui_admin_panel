import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/patisserie_model.dart';

class PatisseriesService extends ModelService<PatisserieModel> {
  PatisseriesService({required super.api, required super.fromJson});



  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_PASTRIES;
  }

}
