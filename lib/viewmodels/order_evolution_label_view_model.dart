import 'package:movegui_admin_panel/widgets/app/shared/order_evolution_panel.dart';
import 'package:movegui_core/models/model.dart';
import 'package:movegui_core/viewmodels/view_models.dart';

class OrderEvolutionLabelViewModel extends ViewModels<Model> {
  final OrderEvolutionPeriod period;
  OrderEvolutionLabelViewModel({
    required super.title,
    required super.enabled,
    required super.routeName,
    required super.model,
    required this.period,
  });
}
