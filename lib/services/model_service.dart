import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:movegui_admin_panel/exception/app_exception.dart';
import 'package:movegui_admin_panel/services/abstract_service.dart';
import 'package:movegui_core/models/model.dart';

abstract class ModelService<M extends Model> extends AbstractService{

  ModelService({required super.api, required super.seedService});
  M Function(Map<String, dynamic> json) get fromJson;

  Future<M> addModel(M model,) async {
    await FirebaseFirestore.instance
        .collection(getCollectionName())
        .doc(model.id)
        .set(model.toJson());

    return model;
  }

  Future<List<M>> allModels() async {
    final snapshot = await FirebaseFirestore.instance
        .collection(getCollectionName())
        .get();

    return snapshot.docs
        .map((doc) => fromJson({...doc.data(), 'id': doc.id}))
        .toList();
  }

  Future<List<M>> getByName(String name,) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(getCollectionName())
        .where('name', isEqualTo: name)
        .get();

    return snapshot.docs
        .map((doc) => fromJson({...doc.data(), 'id': doc.id}))
        .toList();
  }

  Future<M> getModelById(String id,) async {
    final snapshot = await FirebaseFirestore.instance
        .collection(getCollectionName())
        .doc(id)
        .get();
            if (!snapshot.exists ) {
      throw NotDataFoundException(message: 'Data not found: $id');
    }
    return fromJson(snapshot.data()!);
  }

  Future<void> deleteModel(M model) async {
    await FirebaseFirestore.instance
        .collection(getCollectionName())
        .doc(model.id)
        .delete();
  }
}
