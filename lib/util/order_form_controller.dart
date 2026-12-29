import 'package:movegui_admin_panel/services/form_services/form_service.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/forms_ontrollers/form_controller.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/establishment/establishment_model.dart';
import 'package:movegui_core/models/order/order_item_model.dart';
import 'package:movegui_core/models/order/order_model.dart';
import 'package:movegui_core/models/user/user_model.dart';

abstract class OrderFormController<
  M extends EstablishmentModel,
  U extends UserModel,
  I extends OrderItemModel,
  OM extends OrderModel<I>,
  F extends FormController<M>,
  FS extends FormService<M, F>
>
    extends FormController<OM> {
  final OM order;
  final pickupAddressForm = AddressFormController();
  final deliveryAdressForm = AddressFormController();
  AddressModel? selectedPickupAdress;
  AddressModel? selectedDeliveryAdress;

  OrderFormController({required this.order});

  void dispose() {
    pickupAddressForm.dispose();
    deliveryAdressForm.dispose();
    selectedPickupAdress = null;
    selectedDeliveryAdress = null;
  }

  void clear() {
    pickupAddressForm.clear();
    deliveryAdressForm.clear();
  }
}
