import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/widget_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';

class ImagePickerWidget extends StatelessWidget {
  final String? imageUrl;
  final Uint8List? webImage;
  final File? pickedImage;
  final double? width;
  final double? height;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;

  const ImagePickerWidget({
    super.key,
    required this.imageUrl,
    this.webImage,
    this.pickedImage,
    this.width,
    this.height,
    required this.onPickImage,
    required this.onRemoveImage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final hasImage =
        webImage != null ||
        pickedImage != null ||
        (imageUrl?.isNotEmpty ?? false);

    final ImageProvider<Object>? imageProvider = webImage != null
        ? MemoryImage(webImage!)
        : pickedImage != null
        ? FileImage(pickedImage!)
        : imageUrl != null
        ? NetworkImage(imageUrl!)
        : null;

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: InkWell(
              onTap: onPickImage,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: height,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (imageProvider != null)
                      Image(
                        image: imageProvider,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            _buildPlaceholder(theme, context),
                      )
                    else
                      _buildPlaceholder(theme, context),

                    if (hasImage)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: IconButton.filledTonal(
                          tooltip: AppLocalizations.of(
                            context,
                          )!.btn_delete_image,
                          onPressed: onRemoveImage,
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: WidgetConstants.sepWidget),

          hasImage
              ? OutlinedButton.icon(
                  onPressed: onPickImage,
                  icon: Icon(Icons.edit_outlined),
                  label: Text(
                    AppLocalizations.of(context)!.image_change_image_text,
                  ),
                )
              : const SizedBox.shrink(),

          Padding(
            padding: const EdgeInsets.all(2.0),
            child: Text(
              AppLocalizations.of(context)!.image_size_text,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder(ThemeData theme, BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.10),
          child: Icon(
            Icons.add_photo_alternate_outlined,
            size: 30,
            color: theme.colorScheme.primary,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          AppLocalizations.of(context)!.image_add_image_text,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.primary,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          AppLocalizations.of(context)!.select_text,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
