import 'dart:ui';

import 'package:movegui_admin_panel/viewmodels/module_item_view_model.dart';
import 'package:movegui_core/enum/enum_activity_type.dart';
import 'package:movegui_core/enum/enum_module_type.dart';
import 'package:movegui_core/models/model.dart';

class RecentActivityViewModel {
  final ModuleItemViewModel viewModel;
  final String reference;
  final ActivityType type;
  final ActivityStatus status;
  final DateTime createdAt;

  RecentActivityViewModel._({
    required this.viewModel,
    required this.reference,
    required this.type,
    required this.status,
    required this.createdAt,
  });

  factory RecentActivityViewModel({
    required String title,
    required String routeName,
    required String value,
    required bool isActive,
    required String reference,
    required ActivityType type,
    required ActivityStatus status,
    required DateTime createdAt,
    VoidCallback? onTap,
    String? subtitle,
    String? tooltipText,
    TextStyle? subtitleTextStyle,
    TextStyle? titleTextStyle,
    String? imageUrl,
  }) => RecentActivityViewModel._(
    viewModel: ModuleItemViewModel(
      title: title,
      routeName: routeName,
      value: value,
      moduleType: ModuleType.activity,
      isActive: isActive,
    ),
    reference: reference,
    type: type,
    status: status,
    createdAt: createdAt,
  );

  factory RecentActivityViewModel.fromJson(Map<String, dynamic> json) =>
      RecentActivityViewModel._(
        viewModel: ModuleItemViewModel(
          title: json['title'] as String,
          routeName: json['routeName'] as String,
          value: json['value'],
          moduleType: ModuleType.activity,
          isActive: true,
        ),
        reference: json['reference'],
        type: ActivityType.values.firstWhere(
          (type) => type.name == json['type'],
          orElse: () => ActivityType.other,
        ),
        status: ActivityStatus.values.firstWhere(
          (status) => status.name == json['status'],
          orElse: () => ActivityStatus.other,
        ),
        createdAt: Model.parseDateTime(json['createdAt']),
      );
}
