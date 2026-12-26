import 'package:movegui_admin_panel/services/types_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';

class PressingServicesTypesService
    extends TypesService<LaundryServiceTypeModel> {
  PressingServicesTypesService({
    required super.api,
    required super.seedService,
  });

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_PRESSINGS_SERVICES_TYPES;
  }

  @override
  LaundryServiceTypeModel Function(Map<String, dynamic> json) get fromJson =>
      LaundryServiceTypeModel.fromJson;
}
