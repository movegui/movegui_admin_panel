import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:movegui_admin_panel/services/model_service.dart';
import 'package:movegui_admin_panel/viewmodels/recent_activity_view_model.dart';
import 'package:movegui_core/consts/movegui_collections.dart';
import 'package:movegui_core/models/dashboard/recent_activities_model.dart';

class RecentActiviesService extends ModelService<RecentActivitiesModel> {
  RecentActiviesService({required super.api, required super.seedService});

  @override
  RecentActivitiesModel Function(Map<String, dynamic> json) get fromJson =>
      RecentActivitiesModel.fromjson;

  @override
  String getCollectionName() {
    return MoveGuiCollections.COLLECTION_RECENTE_CTIVITES;
  }

  Stream<List<RecentActivityViewModel>> getRecentActivities({int limit = 5}) {
    return FirebaseFirestore.instance
        .collection(getCollectionName())
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .asyncMap((snapshots) async {
          if (snapshots.docs.isEmpty) {
            if (api.env.enableDemoData) {
              return seedService.getRecentActivities();
            }
            return <RecentActivityViewModel>[];
          }

          return snapshots.docs
              .map((doc) => RecentActivityViewModel.fromJson(doc.data()))
              .toList();
        });
  }
}
