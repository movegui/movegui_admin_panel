import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/util/pressing_service_type_form_controller.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/price_type_picker.dart';
import 'package:movegui_admin_panel/widgets/util/status_toggle_widget.dart';
import 'package:movegui_core/consts/validator.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/models/laundry/laundry_service_type_model.dart';
import 'package:movegui_core/widget/input/input_name_widget.dart';
import 'package:movegui_core/widget/input/input_widget.dart';
import 'package:movegui_core/widget/util/layout_buider_widget.dart';

class PressingServiceTypeWidget extends StatelessWidget {
  const PressingServiceTypeWidget({
    super.key,
    required this.controller,
    required this.onStatusChange,
    required this.onPricingTypeChange,
  });
  final PressingServiceTypeFormController controller;
  final ValueChanged<bool> onStatusChange;
  final ValueChanged<PricingType?> onPricingTypeChange;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildGeneralFields(context),
          const SizedBox(height: WidgetConstants.sepWidget),
          StatusToggleWidget(
            isActive: controller.isActive ?? false,
            onChanged: onStatusChange,
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralFields(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilderWidget(
          use2_1: true,
          children: [
            InputNameWidget(
              nameController: controller.name,
              labelText: AppLocalizations.of(
                context,
              )!.pressing_service_type_name_labelText,
              hinterText: AppLocalizations.of(
                context,
              )!.pressing_service_type_name_hinterText,
              nextFocusNode: controller.descriptionFocus,
              icon: Icons.category_outlined,
              nameFocusNode: controller.nameFocusNode,
            ),

            PriceTypePicker(
              pricingType: controller.pricingType ?? PricingType.perItem,
              onPricingTypeChange: onPricingTypeChange,
            ),
          ],
        ),

        const SizedBox(height: WidgetConstants.sepWidget),

        InputWidget(
          controller: controller.description,
          labelText: AppLocalizations.of(context)!.description_title,
          hintText: AppLocalizations.of(
            context,
          )!.pressing_service_type_desc_hinterText,
          textInputType: TextInputType.multiline,
          maxLines: 3,
          validator: MyValidators.textValidator,
          prefixIcon: const Icon(Icons.description_outlined),
          focusNode: controller.descriptionFocus,
          onChange: (String value) {},
          isFullBorder: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ],
    );
  }
}
