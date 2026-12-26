import 'package:movegui_admin_panel/services/establishment_service.dart';
import 'package:movegui_admin_panel/services/interfaces/i_pressing_services.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';

class PressingService
    extends EstablishmentService<LaundryModel, LaundryCatalogItemModel>
    implements IPressingServices {
  PressingService({
    required super.api,
    required super.seedService,
    required super.establishmentMembersService,
    required super.userService,
    required super.fromJsonService,
  });

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_PRESSINGS;
  }

  List<LaundryCatalogItemModel> getServicesByType(
    List<LaundryCatalogItemModel> services,
    LaundryServiceTypeModel? selectedServiceType,
  ) {
    return services
        .where((service) => service.serviceType.id == selectedServiceType?.id)
        .toList();
  }

  @override
  LaundryModel Function(Map<String, dynamic> json) get fromJson =>
      LaundryModel.fromJson;
}
