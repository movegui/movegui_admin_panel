import 'package:movegui_admin_panel/models/types_dahboard_model.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';

class ServicesTypesDashboardModel
    extends TypesDahboardModel<LaundryServiceTypeModel> {
  ServicesTypesDashboardModel({
    required super.staticsItems,
    super.modules,
    required super.types,
  });
}
