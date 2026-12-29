import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/responsive.dart';
import 'package:movegui_admin_panel/widgets/title_text.dart';

import '../widgets/subtitle_text.dart';
import 'assets_manager.dart';

class MyAppFunctions {
  static Future<void> showErrorOrWarningDialog({
    required BuildContext context,
    required String subtitle,
    bool isError = true,
    required Function fct,
  }) async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                isError ? AssetsManager.error : AssetsManager.warning,
                height: 60,
                width: 60,
              ),
              const SizedBox(height: 16.0),
              SubtitleTextWidget(label: subtitle, fontWeight: FontWeight.w600),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Visibility(
                    visible: !isError,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const SubtitleTextWidget(
                        label: "Cancel",
                        color: Colors.green,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const SubtitleTextWidget(
                      label: "OK",
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  static Future<void> imagePickerDialog({
    required BuildContext context,
    required Function cameraFCT,
    required Function galleryFCT,
    required Function removeFCT,
  }) async {
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Center(child: TitlesTextWidget(label: "Choose option")),
          content: SingleChildScrollView(
            child: ListBody(
              children: [
                TextButton.icon(
                  onPressed: () {
                    cameraFCT();
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.camera),
                  label: const Text("Camera"),
                ),
                TextButton.icon(
                  onPressed: () {
                    galleryFCT();
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.browse_gallery),
                  label: const Text("Gallery"),
                ),
                TextButton.icon(
                  onPressed: () {
                    removeFCT();
                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.remove_circle_outline),
                  label: const Text("Remove"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showMoveguiDialog(
    BuildContext context,
    Widget child,
    Color? color,
    List<Widget>? actionsWidget,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.sizeOf(dialogContext);
        final isDesktop = Responsive.isDesktop(dialogContext);

        return AlertDialog(
          backgroundColor: color ?? Theme.of(dialogContext).cardColor,

          content: SizedBox(
            width: isDesktop ? size.width * 0.6 : size.width * 0.95,

            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: size.height * 0.75),
              child: SingleChildScrollView(child: child),
            ),
          ),

          actions: actionsWidget,
        );
      },
    );
  }

  /*
  static void showMoveguiDialog(
    BuildContext context,
    Widget child,
    Color? color,
    List<Widget>? actionsWidget,
  ) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.sizeOf(dialogContext);
        return AlertDialog(
          backgroundColor: color ?? Theme.of(context).cardColor,
          content: SizedBox(
            width: Responsive.isDesktop(dialogContext)
                ? size.width * 0.6
                : size.width * 0.95,
            height: double.infinity,
            child: SingleChildScrollView(child: child),
          ),
          actions: actionsWidget,
        );
      },
    );
  }
  */

  static Future<bool> showConfirmationDialog({
    required BuildContext context,
    required String title,
    required String question,
    Color? color,
    List<Widget>? actionsWidget,
    String? confirButtonTitle,
    String? cancelButtonTitle,
    VoidCallback? onConfirmed,
    VoidCallback? onCancelled,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.sizeOf(dialogContext);
        return AlertDialog(
          title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
          content: SizedBox(
            width: Responsive.isDesktop(dialogContext)
                ? size.width * 0.3
                : size.width * 0.5,
            height: 150,
            child: Center(child: Text(question)),
          ),

          actions:
              actionsWidget ??
              [
                TextButton(
                  onPressed:
                      onCancelled ??
                      () {
                        Navigator.of(context).pop(false);
                      },
                  child: Text(
                    cancelButtonTitle ?? AppLocalizations.of(context)!.btn_no,
                  ),
                ),
                FilledButton(
                  onPressed:
                      onConfirmed ??
                      () {
                        Navigator.of(context).pop(true);
                      },
                  child: Text(
                    confirButtonTitle ?? AppLocalizations.of(context)!.btn_yes,
                  ),
                ),
              ],
        );
      },
    );

    return result ?? false;
  }
}
