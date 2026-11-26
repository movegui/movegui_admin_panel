import 'package:movegui_admin_panel/services/form_services/pressing_services_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/store_form_service.dart';
import 'package:movegui_admin_panel/util/pressing_form_controller.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

class PressingFormService
    extends StoreFormService<LaundryModel, PressingFormController> {
  PressingFormService({
    required super.api,
    required super.userFormService,
    required super.seedService,
    required super.controllerFactory,
    required this.servicesFormService
  });
 
 final  PressingServicesFormService servicesFormService;


  @override
  LaundryModel getDefaultModel() {
    // TODO: implement getDefaultModel
    throw UnimplementedError();
  }

  @override
  Future<LaundryModel> generateModel() {
    return seedService.generatePressing();
  }
  
  @override
  Future<LaundryModel> getModel(PressingFormController controller) {
    // TODO: implement getModel
    throw UnimplementedError();
  }
}
