import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/professional_model.dart';

class ProfessionnelService extends ModelService<ProfessionalModel> {
  ProfessionnelService({required super.api, required super.seedService});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_PROFESSIONNELS;
  }

  @override
  ProfessionalModel Function(Map<String, dynamic> json) get fromJson =>
      ProfessionalModel.fromJson;
}
