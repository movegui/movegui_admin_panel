import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/restaurant_model.dart';

class RestaurantsService extends ModelService<RestaurantModel> {
  RestaurantsService({required super.api, required super.seedService});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_RESTAURANTS;
  }

  @override
  RestaurantModel Function(Map<String, dynamic> json) get fromJson =>
      RestaurantModel.fromJson;
}
