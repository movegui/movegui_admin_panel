import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/methods/show_error_alert.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/viewmodels/establishment_order_view_model.dart';
import 'package:movegui_admin_panel/viewmodels/recent_activity_view_model.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashbord_cards.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/panel/empty_panel.dart';
import 'package:movegui_admin_panel/widgets/app/shared/filter_widget.dart';
import 'package:movegui_admin_panel/widgets/app/shared/recent_actvity_widget.dart';

class RecentActivitiesPanel extends StatefulWidget {
  final Function(RecentActivityViewModel viewModel)? onActivityTap;
  final VoidCallback? onSeeAll;

  const RecentActivitiesPanel({super.key, this.onActivityTap, this.onSeeAll});

  @override
  State<RecentActivitiesPanel> createState() => _RecentActivitiesPanelState();
}

class _RecentActivitiesPanelState extends State<RecentActivitiesPanel> {
  late DashboardService<EstablishmentOrderViewModel> service;
  late Stream<List<RecentActivityViewModel>> activitiesStreams;
  late String selectedFilter;

  @override
  void initState() {
    super.initState();
    service = getIt<DashboardService<EstablishmentOrderViewModel>>();
    _initializeStream();
  }

  void _initializeStream() async {
    activitiesStreams = service.getRecentActivities();
  }

  @override
  Widget build(BuildContext context) {
    return DashBordCards(
      title: AppLocalizations.of(context)!.recent_activity_title,
      icon: Icons.receipt_long,
      trailing: TextButton(
        onPressed: () {
          // Navigation vers toutes les commandes
        },
        child: Text(AppLocalizations.of(context)!.see_all),
      ),
      child: StreamBuilder<List<RecentActivityViewModel>>(
        stream: activitiesStreams,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) {
                return;
              }
              showErrorAlertBar(
                context,
                snapshot.error
                    .toString(), // AppLocalizations.of(context)!.error_loading_orders,
              );
            });
          }

          final activities = snapshot.data ?? [];

          if (activities.isEmpty) {
            return Center(
              child: EmptyPanel(
                icon: Icons.receipt_long_outlined,
                title: AppLocalizations.of(context)!.last_empty_orders_title,
                subtitle: AppLocalizations.of(
                  context,
                )!.last_empty_orders_subtitle,
              ),
            );
          }

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Filtres horizontaux
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: FilterWidget(
                  filters: [
                    AppLocalizations.of(context)!.all_f,
                    AppLocalizations.of(context)!.establishment,
                    AppLocalizations.of(context)!.dashboard_menu_orders,
                    AppLocalizations.of(context)!.dashboard_menu_customers,
                    AppLocalizations.of(context)!.dashboard_menu_payments,
                    AppLocalizations.of(context)!.system,
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Liste des activités
              ...activities.map(
                (activity) => RecentActivityWidget(activity: activity),
              ),
            ],
          );
        },
      ),
    );
  }
}
