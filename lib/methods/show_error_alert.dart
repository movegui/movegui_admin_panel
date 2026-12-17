import 'package:material_ui/material_ui.dart';

void showErrorAlertBar(BuildContext context, String message) {

    ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          const Icon(
            Icons.error,
            color: Colors.white,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
      backgroundColor: Colors.red.shade700,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
       dismissDirection: DismissDirection.down,
    ),
  );


/*
  CherryToast.error(
    backgroundColor: Theme.of(context).cardColor,
    actionHandler: () {},
    action: Text(message, style: const TextStyle(color: Colors.red)),
    title: const Text(''),
    enableIconAnimation: false,
    // displayTitle: false,
    animationDuration: const Duration(milliseconds: 1000),
    autoDismiss: false,
  ).show(context);
  */
}


/*

void showAlertBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.white,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
      backgroundColor: Colors.green.shade700,
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 4),
       dismissDirection: DismissDirection.up,
    ),
  );
}
 */