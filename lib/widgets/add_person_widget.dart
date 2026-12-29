import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/util/person_form_controller.dart';
import 'package:movegui_admin_panel/widgets/app/shared/picker/gender_picker.dart';
import 'package:movegui_admin_panel/widgets/image_picker_widget.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/enum/enum_adress_type.dart';
import 'package:movegui_core/widget/adresse/addresses_list_widget.dart';
import 'package:movegui_core/widget/input/input_email_widget.dart';
import 'package:movegui_core/widget/input/input_name_widget.dart';
import 'package:movegui_core/widget/input/input_phone_widget.dart';
import 'package:movegui_core/widget/picker/birthdate_picker.dart';
import 'package:movegui_core/widget/util/separator_widget.dart';

class AddPersonWidget extends StatelessWidget {
  final PersonFormController personForm;
  final ValueChanged<String?> onCommuneChange;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;
  final void Function(AdressType?) onAdressTypeChange;
  final ValueChanged<String?> onGenderChanged;
  final ValueChanged<DateTime?>? onBirthDateChanged;
  final bool? showBild;

  const AddPersonWidget({
    super.key,
    required this.onBirthDateChanged,
    required this.onGenderChanged, // Pass callback
    required this.onPickImage,
    required this.onRemoveImage,
    this.showBild = true,
    required this.onAdressTypeChange,
    required this.onCommuneChange,
    required this.personForm,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    return Center(
      child: Column(
        children: [
          _buildStoreWidget(context, isDesktop),
          SizedBox(height: WidgetConstants.sepWidget),
        ],
      ),
    );
  }

  Widget _buildStoreWidget(BuildContext context, bool isDesktop) {
    return Card(
      elevation: 3,
      child: Flex(
        direction: isDesktop ? Axis.horizontal : Axis.vertical,
        children: [
          !isDesktop
              ? _buildImagePicker(context, isDesktop)
              : SizedBox(width: 4, height: 4),
          if (isDesktop)
            Expanded(flex: 4, child: _buildFormFields(context))
          else
            _buildFormFields(context),
          const SizedBox(width: 4, height: 4),
          isDesktop
              ? _buildImagePicker(context, isDesktop)
              : SizedBox(width: 8, height: 8),
        ],
      ),
    );
  }

  Widget _buildImagePicker(BuildContext context, bool isDesktop) {
    final imagePicker = ImagePickerWidget(
      webImage: personForm.webImage,
      pickedImage: personForm.pickedImage,
      imageUrl: personForm.profileImageUrl,
      onPickImage: onPickImage,
      onRemoveImage: onRemoveImage,
    );

    final validatedImagePicker = FormField<bool>(
      validator: (_) {
        return personForm.hasImage ? null : 'Veuillez choisir une image.';
      },
      builder: (field) => Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          imagePicker,
          if (field.errorText != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                field.errorText!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );

    if (isDesktop) {
      return Flexible(
        flex: 1,
        child: Padding(
          padding: const EdgeInsets.only(
            right: WidgetConstants.sepWidgetHeight * 2,
          ),
          child: validatedImagePicker,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: validatedImagePicker,
    );
  }

  Widget _buildFormFields(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: GenderPicker(
                  onGenderChanged: (value) {
                    onGenderChanged.call(value);
                  },
                  gender: personForm.gender,
                ),
              ),
            ),
            SizedBox(width: WidgetConstants.sepWidget), // optional spacing
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: BirthdatePicker(
                  onBirthDateChanged: (value) {
                    onBirthDateChanged!.call(value);
                  },
                  birthDate: personForm.birthDate,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: WidgetConstants.sepWidget),

        InputNameWidget(
          nameController: personForm.firstName,
          nameFocusNode: personForm.firstNameFocusNode,
          hinterText: AppLocalizations.of(context)!.input_hint_first_name,
        ),

        SizedBox(height: WidgetConstants.sepWidget),

        InputNameWidget(
          nameController: personForm.lastName,
          nameFocusNode: personForm.lastNameFocusNode,
          hinterText: AppLocalizations.of(context)!.input_hint_last_name,
        ),

        SizedBox(height: WidgetConstants.sepWidget),

        InputEmailWidget(
          emailController: personForm.email,
          emailFocusNode: personForm.emailFocusNode,
        ),

        SizedBox(height: WidgetConstants.sepWidget),

        InputPhoneWidget(
          phoneController: personForm.phone,
          phoneFocusNode: personForm.phoneFocusNode,
        ),

        SizedBox(height: WidgetConstants.sepWidget),

        AddressesListWidget(
          addressesForms: personForm.adressesForms,
          defaultAdress: personForm.adressesForms[0],
          onDefaultAddressChanged: (String? value) {},
        ),

        SeparatorWidget(height: WidgetConstants.sepWidget),
      ],
    );
  }
}
