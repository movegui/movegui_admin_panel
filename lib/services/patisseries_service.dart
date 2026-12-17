import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/patisserie_model.dart';

class PatisseriesService extends ModelService<PatisserieModel> {
  PatisseriesService({required super.api, required super.seedService});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_PASTRIES;
  }

  @override
  PatisserieModel Function(Map<String, dynamic> json) get fromJson =>
      PatisserieModel.fromJson;
}
