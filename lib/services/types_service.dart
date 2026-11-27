
import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/models/types_model.dart';

abstract class TypesService<M extends TypesModel> extends ModelService<M> {
  TypesService({required super.api, required super.fromJson});

}



