import 'package:movegui_admin_panel/services/form_services/form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_article_form_service.dart';
import 'package:movegui_admin_panel/services/form_services/pressing_services_type_form_service.dart';
import 'package:movegui_admin_panel/util/pressing_service_form_controller.dart';
import 'package:movegui_core/enum/enum_establishment_category.dart';
import 'package:movegui_core/models/laundry/laundry_catalog_item_model.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:uuid/uuid.dart';

class PressingServicesFormService
    extends
        FormService<LaundryCatalogItemModel, PressingServiceFormController> {
  PressingServicesFormService({
    required super.seedService,
    required super.controllerFactory,
    required super.api,
    required this.servicesTypeFormService,
    required this.articleFormService,
  });

  final PressingServicesTypeFormService servicesTypeFormService;
  final PressingArticleFormService articleFormService;

  @override
  Future<LaundryCatalogItemModel> generateModel() {
    return seedService.getGeneratedPressingService();
  }

  @override
  LaundryCatalogItemModel getDefaultModel() {
    return LaundryCatalogItemModel(
      id: Uuid().v4(),
      serviceType: LaundryServiceTypeModel(
        id: PricingType.fixed.id,
        name: 'default',
        description: 'default',
        pricingType: PricingType.perItem,
        createdAt: DateTime.now(),
        isActive: false,
      ),
      minPrice: 0.0,
      maxPrice: 0.0,
      basePrice: 0.0,
      name: 'default',
      createdAt: DateTime.now(),
      description: '',
      productId: '',
      establishmentCategory: EstablishmentCategory.laundry_etablishment,
    );
  }

  @override
  Future<LaundryCatalogItemModel> getModel(
    PressingServiceFormController controller,
  ) async {
    return LaundryCatalogItemModel(
      id: controller.id ?? Uuid().v4(),
      serviceType:
          controller.serviceType ??
          await servicesTypeFormService.getModel(
            controller.serviceTypeFormController,
          ),
      minPrice: double.parse(controller.minPrice.text),
      maxPrice: double.parse(controller.maxPrice.text),
      basePrice: controller.basePrice ?? 0.0,
      name:
          '${controller.serviceType?.name}_${controller.articleFormController.name.text}', // controller.name.text,
      createdAt: controller.createdAt ?? DateTime.now(),
      description: controller.description.text,
      estimatedDuration: Duration(
        hours: int.parse(controller.processingTime.text),
      ),
      isActive: controller.active,
      currency: controller.currency,
      productId: controller.productId,
      establishmentCategory: controller.establishmentCategory,
    );
  }
}
