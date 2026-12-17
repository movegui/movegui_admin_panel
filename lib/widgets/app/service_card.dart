import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/viewmodels/config_view_model.dart';
import 'package:movegui_core/extension/config_type_ui_extension.dart';

class ServiceCard extends StatelessWidget {
  final ConfigViewModel service;
  /*
  final String title;
  final String? subtitleText;
  final IconData icon;
  final int? count;
  final Color color;
  final VoidCallback onPress;
  */
  const ServiceCard({
    super.key,
    required this.service,
    /*
    required this.title,
    required this.icon,
    this.count,
    required this.color,
    this.subtitleText,
    required this.onPress,
    */
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Card(
        color: service.config.color.withValues(alpha: 0.10),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: service.config.color.withValues(alpha: 0.10),
            child: Icon(service.config.icon, color: service.config.color),
          ),
          title: Text(
            service.viewModel.title,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: service.config.color),
            maxLines: 1,
             overflow: TextOverflow.ellipsis,
            
          ),
          /*
          subtitle: service.viewModel.subtitle != null && (service.viewModel.subtitle?.isNotEmpty ?? false)
              ? Text(
                  service.viewModel.subtitle ?? '',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: service.config.color),
                  maxLines: 1,
                   overflow: TextOverflow.ellipsis,
                )
              : 
              */
              subtitle: Text(
                  service.viewModel.value ?? '',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: service.config.color),
                  maxLines: 1,
                   overflow: TextOverflow.ellipsis,
                ),

          onTap: service.viewModel.onTap,
          hoverColor: service.config.color.withValues(alpha: 0.30),
        ),
      ),
    );
  }
}
