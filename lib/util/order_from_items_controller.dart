import 'package:movegui_admin_panel/util/form_controller.dart';
import 'package:movegui_core/models/catalog_item_model.dart';
import 'package:movegui_core/models/order/order_item_model.dart';

abstract class OrderFromItemsController<
  S extends CatalogItemModel,
  I extends OrderItemModel<S>
>
    extends FormController<I> {}
