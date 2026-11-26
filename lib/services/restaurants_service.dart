
class RestaurantsService extends ModelService<RestaurantModel> {
  RestaurantsService({required super.api, required super.fromJson});

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_RESTAURANTS;
  }
}

