import 'package:movegui_admin_panel/services/api_service.dart';
import 'package:movegui_admin_panel/services/seed_service.dart';

abstract class AbstractService {
    final ApiService api;
    final SeedService seedService;
  AbstractService({required this.api, required this.seedService});
  

  String getCollectionName();
}