import 'dart:io';
import 'dart:typed_data';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/forms_ontrollers/form_controller.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/establishment/establishment_model.dart';
import 'package:movegui_core/models/open_hours_model.dart';
import 'package:movegui_core/models/user/user_model.dart';
import 'package:uuid/uuid.dart';

abstract class StoreFormController<T extends EstablishmentModel>
    extends FormController<T> {
  String? id = Uuid().v4();
  final name = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final description = TextEditingController();
  final nameFocus = FocusNode();
  final descriptionFocus = FocusNode();
  final emailFocus = FocusNode();
  final telephonFocus = FocusNode();
  final addressForm = AddressFormController();
  List<UserModel>? staff = [];
  List<OpenHoursModel> weeklyHours = [];
  File? pickedImage;
  Uint8List? webImage;
  EstablishmentType? establishmentType = EstablishmentType.other;
  AddressModel? adressModel;
  double? rating;
  int? reviewCount;
  String? imageUrl;
  bool? isCompleted = false;
  bool? isActive = true;
  bool editMode = false;

  void dispose() {
    name.dispose();
    phone.dispose();
    email.dispose();
    description.dispose();
    addressForm.dispose();
  }

  bool get hasImage =>
      pickedImage != null ||
      webImage != null ||
      (imageUrl != null && imageUrl!.isNotEmpty);

  void clear() {
    name.clear();
    description.clear();
    phone.clear();
    email.clear();
    addressForm.clear();
    pickedImage = null;
    webImage = null;
    staff!.clear();
    weeklyHours.clear();
    establishmentType = EstablishmentType.other;
    adressModel = null;
    rating = null;
    reviewCount = null;
    isCompleted = false;
  }

  @override
  Future<void> setData(T model) async {
    id = model.id;
    name.text = model.name;
    phone.text = model.phone;
    email.text = model.email;
    description.text = model.description ?? '';
    await addressForm.setData(model.address);
    imageUrl = model.imageUrl;
    rating = model.rating ?? 0.0;
    reviewCount = model.reviewCount ?? 0;
    weeklyHours = model.weeklyHours;
    isCompleted = model.isComplete;
    isActive = model.isActive ?? true;
    establishmentType = model.establishmentType;
  }
}
