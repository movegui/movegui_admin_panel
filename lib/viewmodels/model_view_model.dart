import 'package:movegui_core/models/model.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class ModelViewModel extends ViewModels<Model> {
  ModelViewModel({
    required super.title,
    super.subtitle,
    required super.enabled,
    required super.routeName,
    required super.model,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ModelViewModel && other.model.id == model.id;
  }

  @override
  int get hashCode => model.id.hashCode;
}
