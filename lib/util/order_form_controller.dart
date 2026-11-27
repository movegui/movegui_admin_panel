
import 'package:movegui_admin_panel/services/form_services/form_service.dart';
import 'package:movegui_admin_panel/util/address_form_controller.dart';
import 'package:movegui_admin_panel/util/form_controller.dart';
import 'package:movegui_core/models/adress_model.dart';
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
  FS extends FormService<M,F>>
    extends FormController<OM> {
  final OM order;
  final pickupAddressForm = AddressFormController();
  final deliveryAdressForm = AddressFormController();
  AdressModel? selectedPickupAdress;
  AdressModel? selectedDeliveryAdress;

  OrderFormController({required this.order });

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
