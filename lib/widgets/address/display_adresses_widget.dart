import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movegui_admin_panel/consts/app_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/services/form_services/adress_form_service.dart';
import 'package:movegui_admin_panel/services/localisation_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/services/seed_service.dart';
import 'package:movegui_admin_panel/services/user_service.dart';
import 'package:movegui_admin_panel/widgets/address/default_store_or_position_address_widget.dart';
import 'package:movegui_admin_panel/widgets/address/display_adress_widget.dart';
import 'package:movegui_admin_panel/widgets/util/btn_register_cancel_widget.dart';
import 'package:movegui_core/consts/app_colors.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/error/message_widget.dart';
import 'package:movegui_core/forms_ontrollers/address_form_controller.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/address_model.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/widget/adresse/addresses_list_widget.dart';
import 'package:movegui_core/widget/button/button_widget.dart';

class DisplayAdressesWidget extends ConsumerStatefulWidget {
  final AddressModel? storeAddress;
  final AddressModel? currentAddress;
  final List<AddressModel?>? addresses;
  final String? storeSelectionTitle;
  final void Function(bool? value, String? selectedId) onChange;
  final void Function(bool? value, String? selectedId) onStoreSelection;
  final void Function(bool? value, String? selectedId)
  onCurrentPositionSelection;
  final String? storeName;

  const DisplayAdressesWidget({
    super.key,
    required this.addresses,
    required this.onChange,
    required this.storeAddress,
    required this.onStoreSelection,
    required this.onCurrentPositionSelection,
    required this.currentAddress,
    this.storeSelectionTitle,
    this.storeName,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      DisplayAdressesWidgetState();
}

class DisplayAdressesWidgetState extends ConsumerState<DisplayAdressesWidget> {
  late SeedService seedService;
  bool enabled = false;
  bool isValid = false;
  late UserService userService;
  String adressId = '';
  late AdressFormService adressFormService;
  List<AddressFormController> formControllers = [];
  late LocalisationService localisationService;
  // late AdressService adressService;
  String _defaultAddressId = '';
  // AdressModel? currentAddress = null;
  bool isLoading = true;
  late AddressFormController _defaultAdressForm;

  @override
  void initState() {
    super.initState();
    seedService = getIt<SeedService>();
    userService = getIt<UserService>();
    adressFormService = getIt<AdressFormService>();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      formControllers = await adressFormService.getFormControllers(
        widget.addresses ?? [],
      );
      await setDefaultId();
    });
  }

  Future<void> setDefaultId() async {
    final addresses = widget.addresses ?? [];
    for (final address in addresses) {
      if (address!.isDefault) {
        final defaulAddressForm = await adressFormService.getFormController(
          address,
        );

        setState(() {
          _defaultAddressId = address.id;
          _defaultAdressForm = defaulAddressForm;
        });

        return;
      }
    }
    if (addresses.isNotEmpty) {
      final defaulAddressForm = await adressFormService.getFormController(
        addresses[0],
      );
      setState(() {
        _defaultAddressId = addresses[0]?.id ?? '';
        addresses[0]?.isDefault = true;
        _defaultAdressForm = defaulAddressForm;
      });
    }
  }

  Future<List<AddressModel?>?> getAddresses() async {
    return await adressFormService.getModels(formControllers);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _cancelFct(BuildContext dialogContext, WidgetInfo item) async {
    if (!item.enabled) {
      MessageWidget.errorMessage(
        dialogContext,
        CoreLocalizations.of(dialogContext)!.deactivate_button_title,
        CoreLocalizations.of(dialogContext)!.deactivate_button_message,
        Icon(Icons.error, color: AppColors.error),
        FlushbarPosition.TOP,
      );
    } else {
      Navigator.pop(dialogContext);
    }
  }

  Future<void> _registerFct(
    BuildContext dialogContext,
    WidgetInfo item,
    AddressFormController addressForm,
  ) async {
    if (!item.enabled) {
      MessageWidget.errorMessage(
        dialogContext,
        CoreLocalizations.of(dialogContext)!.deactivate_button_title,
        CoreLocalizations.of(dialogContext)!.deactivate_button_message,
        Icon(Icons.error, color: AppColors.error),
        FlushbarPosition.TOP,
      );
    } else {
      Navigator.pop(dialogContext);
      await addNewAdresse(item, addressForm, _defaultAddressId);
    }
  }

  Future<void> _addAdress(BuildContext dialogContext, WidgetInfo item) async {
    final addressForm = AddressFormController();
    if (!item.enabled) {
      MessageWidget.errorMessage(
        context,
        CoreLocalizations.of(context)!.deactivate_button_title,
        CoreLocalizations.of(context)!.deactivate_button_message,
        Icon(Icons.error, color: AppColors.error),
        FlushbarPosition.TOP,
      );
    } else {
      await showDialog(
        context: dialogContext,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(
              AppLocalizations.of(dialogContext)!.add_new_adress_title,
            ),

            content: SizedBox(
              width: MediaQuery.of(dialogContext).size.width * 0.6,
              child: SingleChildScrollView(
                child: AddressesListWidget(
                  addressesForms: [addressForm],
                  defaultAdress: _defaultAdressForm,
                  onDefaultAddressChanged: (String? value) async {
                    final defaultAdress = widget.addresses?.firstWhere(
                      (address) => address?.id == value,
                      orElse: () => widget.addresses![0],
                    );
                    final defaultAdressForm = await adressFormService
                        .getFormController(defaultAdress);
                    setState(() {
                      _defaultAdressForm = defaultAdressForm;
                    });
                  },
                ),
              ),
            ),

            actions: [
              BtnRegisterCancelWidget(
                actionFCT: (item) async {
                  _registerFct(dialogContext, item, addressForm);
                },
                cancelFCT: (item) async {
                  await _cancelFct(dialogContext, item);
                },
              ),
            ],
          );
        },
      );
    }
  }

  Future<void> updateAdress(int index) async {
    final addressForm = formControllers[index];
    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.add_new_adress_title),

          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.6,
            child: SingleChildScrollView(
              child: AddressesListWidget(
                addressesForms: [addressForm],
                defaultAdress: _defaultAdressForm,
                onDefaultAddressChanged: (String? value) async {
                  final defaultAdress = widget.addresses?.firstWhere(
                    (address) => address?.id == value,
                    orElse: () => widget.addresses![0],
                  );
                  final defaultAdressForm = await adressFormService
                      .getFormController(defaultAdress);
                  setState(() {
                    _defaultAdressForm = defaultAdressForm;
                  });
                },
              ),
            ),
          ),

          actions: [
            BtnRegisterCancelWidget(
              actionFCT: (item) async {
                widget.onChange.call(true, _defaultAddressId);
                Navigator.pop(context);
              },
              cancelFCT: (item) async {
                await _cancelFct(dialogContext, item);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> addNewAdresse(
    WidgetInfo item,
    AddressFormController adressForm,
    String defaultId,
  ) async {
    if (formControllers.length < AppConstants.MAX_ADRESSES) {
      setState(() {
        formControllers.add(adressForm);
      });
      widget.onChange.call(true, defaultId);
    } else {
      final l10n = AppLocalizations.of(context)!;

      MessageWidget.errorMessage(
        context,
        l10n.max_adress_title,
        l10n.max_adress_message,
        Icon(Icons.error, color: AppColors.error),
        FlushbarPosition.TOP,
      );
    }
  }

  Future<void> removeAdress(int index) async {
    AddressFormController? deletedAdress;
    setState(() {
      deletedAdress = formControllers.removeAt(index);
      widget.onChange.call(true, _defaultAddressId);
    });
    if (deletedAdress != null) {
      if (deletedAdress?.id == _defaultAddressId) {
        await setDefaultId();
      }
    }
  }

  Future<void> onDefaultChange(String? value) async {
    setState(() {
      _defaultAddressId = value!;
      for (final elem in formControllers) {
        elem.isDefault = elem.id == value;
      }
    });
    widget.onChange.call(true, value);
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    if (widget.currentAddress == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        SizedBox(height: 4),

        DefaultStoreOrPositionAddressWidget(
          onDefaultChange: (String? value) {
            setState(() {
              _defaultAddressId = value!;
              widget.onCurrentPositionSelection(true, value);
            });
          },
          model: widget.currentAddress,
          defaultId: _defaultAddressId,
          title: AppLocalizations.of(context)!.my_position,
          locationTitle: AppLocalizations.of(context)!.current_position,
        ),

        SizedBox(height: 4),

        DefaultStoreOrPositionAddressWidget(
          onDefaultChange: (String? value) {
            setState(() {
              _defaultAddressId = value!;
              widget.onStoreSelection(true, value);
            });
          },
          model: widget.storeAddress,
          defaultId: _defaultAddressId,
          title: widget.storeSelectionTitle,
          locationTitle: widget.storeName,
        ),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: formControllers.length,
          itemBuilder: (context, index) {
            adressId = formControllers[index].id;
            final formController = formControllers[index];
            return Center(
              child: Container(
                width: Responsive.isDesktop(context)
                    ? size.width * 0.5
                    : double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DisplayAdressWidget(
                  formController: formController,
                  onRemove: () async {
                    await removeAdress(index);
                  },
                  onEdit: () async {
                    await updateAdress(index);
                  },
                  onDefaultChange: (value) async {
                    await onDefaultChange(value);
                  },
                  defaultId: _defaultAddressId,
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: WidgetConstants.sepWidget);
          },
        ),
        SizedBox(height: 2),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: formControllers.length < AppConstants.MAX_ADRESSES
                  ? ButtonWidget(
                      onPressed: (item) async {
                        _addAdress(context, item);
                      },
                      buttonItem: WidgetInfo(
                        title: CoreLocalizations.of(context)!.btn_add_adress,
                        enabled: true,
                        routeName: '',
                      ),
                      icon: Icon(Icons.add),
                    )
                  : SizedBox(),
            ),
          ],
        ),
      ],
    );
  }
}
