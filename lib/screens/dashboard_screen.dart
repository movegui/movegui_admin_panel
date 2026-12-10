import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_page.dart';

class DashboardScreen extends StatefulWidget {
  final Widget Function(
    DashbordProgressionDataModel models,
    DashboardService service,
  )?
  pageBuilder;

  const DashboardScreen({super.key, this.pageBuilder});

  @override
  State<StatefulWidget> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  late final DashboardService service;
  late final Future<DashbordProgressionDataModel> stats;

  @override
  void initState() {
    super.initState();

    service = getIt<DashboardService>();
    stats = service.loadDashboardItems(FirebaseFirestore.instance);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<DashbordProgressionDataModel>(
        future: stats,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final stats = snapshot.data ?? DashbordProgressionDataModel.empty();

          return widget.pageBuilder?.call(stats, service) ??
              DashboardPage(stats: stats, service: service);
        },
      ),
    );
  }
}
