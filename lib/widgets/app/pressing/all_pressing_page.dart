import 'package:another_flushbar/flushbar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/methods/functions.dart';
import 'package:movegui_admin_panel/providers/establishment_model_provider.dart';
import 'package:movegui_admin_panel/services/pressing_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_header.dart';
import 'package:movegui_admin_panel/widgets/app/pressing/establishment_tool_bar_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/establishment_tab_header_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/establishment_tab_row_widget.dart';
import 'package:movegui_core/consts/app_colors.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/enum/enum_establishment_type.dart';
import 'package:movegui_core/error/message_widget.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/laundry/laundry_model.dart';

class AllPressingPage extends ConsumerStatefulWidget {
  const AllPressingPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => AllPressingPageState();
}

class AllPressingPageState extends ConsumerState<AllPressingPage> {
  List<LaundryModel> pressings = [];
  late List<LaundryModel> allPressings = [];
  late PressingService pressingService;
  bool isloading = false;

  @override
  void initState() {
    pressingService = getIt<PressingService>();
    initList();
    super.initState();
  }

  Future<void> initList() async {
    setState(() {
      isloading = true;
    });
    allPressings = await pressingService.allModels();

    setState(() {
      pressings = allPressings;
      isloading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DashboardHeader(
          title: AppLocalizations.of(context)!.pressing_all_dashboard_title,
          subtitle: AppLocalizations.of(
            context,
          )!.pressing_all_dashboard_sub_title,
          onPressed: () async {
            context.go(RouteConstants.PRESSING_ADD_ROUTE);
          },
          buttonText: AppLocalizations.of(context)!.btn_add_pressing,
        ),
        const SizedBox(height: WidgetConstants.sepWidget),
        EstablishmentToolBarWidget(
          searchQuery: '',
          selectedStatus: PressingStatusFilter.active,
          totalCount: 3,
          onSearchChanged: (String value) {
            final filteredPressings = filterByName(allPressings, value);
            setState(() {
              pressings = filteredPressings;
            });
          },
          onStatusChanged: (PressingStatusFilter status) {
            final filteredPressings = filterByStatus(allPressings, status);
            setState(() {
              pressings = filteredPressings;
            });
          },
          type: EstablishmentType.laundry,
        ),
        const SizedBox(height: WidgetConstants.sepWidget),
        Card(
          child: SafeArea(
            child: SingleChildScrollView(
              child: Center(
                child: Form(
                  //   key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      EstablishmentTabHeaderWidget(),
                      SizedBox(height: WidgetConstants.sepWidgetHeight),
                      ...pressings.map(
                        (press) => Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              ref
                                  .read(
                                    EstablishmentModelProvider
                                        .storeModelProvider,
                                  )
                                  .setStoreId(press.id);

                              context.go(
                                '${RouteConstants.STORE_DETAIL_ROUTE}/${press.id}',
                              );
                            },
                            hoverColor: AppColors.selectionColor.withValues(
                              alpha: 0.08,
                            ),
                            child: EstablishmentTabRowWidget<EstablishmentViewModel>(
                              establishment: EstablishmentViewModel(
                                title: press.name,
                                routeName:
                                    '${RouteConstants.PRESSING_EDIT_ROUTE}/${press.id}',
                                value: press.id,
                                isActive: press.isActive ?? false,
                                type: EstablishmentType.laundry,
                                adress: press.address.address,
                                phone: press.phone,
                                district: press.address.district ?? '',
                                adressType: press.address.adressType,
                                municipality:
                                    toCommuneName(press.address.minucipality) ??
                                    '',
                                email: press.email,
                                id: press.id,
                              ),
                              onEdit: (EstablishmentViewModel establishment) {
                                context.push(
                                  '${RouteConstants.PRESSING_EDIT_ROUTE}/${establishment.model.id}',
                                );
                              },
                              onDelete:
                                  (EstablishmentViewModel establishment) async {
                                    MessageWidget.errorMessage(
                                      context,
                                      CoreLocalizations.of(
                                        context,
                                      )!.deactivate_button_title,
                                      CoreLocalizations.of(
                                        context,
                                      )!.deactivate_button_message,
                                      Icon(Icons.error, color: AppColors.error),
                                      FlushbarPosition.TOP,
                                    );
                                  },
                              onChangeStatus:
                                  (EstablishmentViewModel establishment) {
                                    setState(() {
                                      final pressing = pressings.firstWhere(
                                        (pressing) =>
                                            pressing.id ==
                                            establishment.model.id,
                                      );
                                      pressing.isActive =
                                          !establishment.model.isActive!;
                                      pressingService.addModel(pressing);
                                    });
                                  },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<LaundryModel> filterByName(
    List<LaundryModel> pressings,
    String searchQuery,
  ) {
    final query = searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return pressings;
    }

    return pressings.where((pressing) {
      return pressing.name.toLowerCase().contains(query);
    }).toList();
  }

  List<LaundryModel> filterByStatus(
    List<LaundryModel> pressings,
    PressingStatusFilter selectedStatus,
  ) {
    switch (selectedStatus) {
      case PressingStatusFilter.all:
        return pressings;

      case PressingStatusFilter.active:
        return pressings
            .where((pressing) => pressing.isActive == true)
            .toList();

      case PressingStatusFilter.inactive:
        return pressings
            .where((pressing) => pressing.isActive != true)
            .toList();
    }
  }

  /*
  Future<void> _deletePressing(
    BuildContext dialogContext,
    LaundryModel pressing,
  ) async {
    final result = await MyAppFunctions.showConfirmationDialog(
      context: context,
      title: AppLocalizations.of(context)!.delete_pressing_title,
      question: AppLocalizations.of(context)!.delete_pressing_question,
    );
    if (result) {
      final index = pressings
          .indexWhere((press) => press.id == pressing.id)
          .toInt();
      if (index == -1) {
        return;
      }
      pressingService.deleteModel(pressing);
      setState(() {});
    }
  }
  */
}
