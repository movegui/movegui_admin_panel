import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/geo_cordinates_model.dart';
import 'package:movegui_admin_panel/services/form_services/form_service.dart';
import 'package:uuid/uuid.dart';

class AdressFormService
    extends FormService<AddressModel, AddressFormController> {
  AdressFormService({
    required super.api,
    required super.seedService,
    required super.controllerFactory,
  });

  @override
  Future<AddressModel> getModel(AddressFormController controller) async {
    return AddressModel(
      address: controller.address.text,
      id: controller.id,
      name:
          '${controller.address.text}_${controller.district.text}_${controller.selectedMunicipality}',
      createdAt: controller.createdAt ?? DateTime.now(),
      district: controller.district.text,
      minucipality: controller.selectedMunicipality,
      geoCordinates: GeoCordinatesModel(
        longitude: controller.longitude.text.isNotEmpty
            ? double.parse(controller.longitude.text)
            : null,
        latitude: controller.latitude.text.isNotEmpty
            ? double.parse(controller.latitude.text)
            : null,
      ),
      adressType: controller.selectedType,
      isDefault: controller.isDefault,
    );
  }

  @override
  AddressModel getDefaultModel() {
    return AddressModel(
      address: '',
      id: Uuid().v4(),
      name: '',
      createdAt: DateTime.now(),
      district: '',
      minucipality: 'di',
      geoCordinates: GeoCordinatesModel(longitude: 0.0, latitude: 0.0),
      adressType: AdressType.home,
      isDefault: false,
    );
  }

  @override
  Future<AddressModel> generateModel() async {
    return await seedService.getgeneratedAdress();
  }
}
