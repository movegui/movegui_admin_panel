
import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/models/professional_model.dart';

class ProfessionnelService extends ModelService<ProfessionalModel> {
  ProfessionnelService({required super.api, required super.fromJson});

  

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_PROFESSIONNELS;
  }

}
