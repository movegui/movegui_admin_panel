import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/models/dashbord_progression_data_model.dart';
import 'package:movegui_admin_panel/services/dashboard_service.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dash_board_side_menu.dart';
import 'package:movegui_admin_panel/widgets/app/dashboard/dashboard_page.dart';
import 'package:movegui_admin_panel/widgets/web/main_page.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<StatefulWidget> createState() => AdminDashboardScreenState();
}

class AdminDashboardScreenState extends State<AdminDashboardPage> {
  late final DashboardService service;
  late final Future<DashbordProgressionDataModel> model;

  @override
  void initState() {
    super.initState();

    service = getIt<DashboardService>();
    model = service.loadDashboardItems(FirebaseFirestore.instance);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<DashbordProgressionDataModel>(
        future: model,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('No dashboard data available.'));
          }

          final models = snapshot.data!;
          return MainPage(
            sideWidget: DashBoardSideMenu(
              platformPermissions: {},
              establishmentPermissions: {},
            ),
            mainWidget: DashboardPage(stats: models, service: service),
          );
        },
      ),
    );
  }
}
