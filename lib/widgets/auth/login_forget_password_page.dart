import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:movegui_admin_panel/consts/route_constants.dart';
import 'package:movegui_admin_panel/l10n/app_localizations.dart';
import 'package:movegui_admin_panel/services/my_app_functions.dart';
import 'package:movegui_admin_panel/widgets/app/auth/validation_button.dart';
import 'package:movegui_admin_panel/widgets/subtitle_text.dart';
import 'package:movegui_admin_panel/widgets/title_text.dart';
import 'package:movegui_core/consts/validator.dart';
import 'package:movegui_core/consts/widget_constants.dart';
import 'package:movegui_core/l10n/core_localizations.dart';
import 'package:movegui_core/models/widget_info.dart';
import 'package:movegui_core/widget/util/separator_widget.dart';

class LoginForgetPasswordPage extends StatefulWidget {
  const LoginForgetPasswordPage({super.key});
  @override
  State<StatefulWidget> createState() => LoginForgetPasswordPageState();
}

class LoginForgetPasswordPageState extends State<LoginForgetPasswordPage> {
  late final TextEditingController _emailController;

  late final FocusNode _emailFocusNode;

  final _formkey = GlobalKey<FormState>();
  bool obscureText = true;

  bool isloading = false;
  FirebaseAuth? auth;

  Future<void> _resetFct(WidgetInfo item) async {
    final isValid = _formkey.currentState!.validate();
    FocusScope.of(context).unfocus();

    if (isValid && item.enabled) {
      try {
        setState(() {
          isloading = true;
        });

        await auth?.sendPasswordResetEmail(email: _emailController.text.trim());

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.success_login_reset_password,
                style: const TextStyle(color: Colors.white, fontSize: 16.0),
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 1),
              behavior: SnackBarBehavior.floating,
            ),
          );
        Navigator.pushNamed(context, item.routeName!);
      } on FirebaseAuthException {
        MyAppFunctions.showErrorOrWarningDialog(
          context: context,
          subtitle: AppLocalizations.of(context)!.exception_login_message,
          fct: () {},
        );
      } finally {
        isloading = false;
      }
    }
  }

  @override
  void initState() {
    _emailController = TextEditingController();
    _emailFocusNode = FocusNode();
    try {
      auth = FirebaseAuth.instance;
    } catch (e) {
      MyAppFunctions.showErrorOrWarningDialog(
        context: context,
        subtitle: AppLocalizations.of(
          context,
        )!.error_firebase_initialisation.toString(),
        fct: () {},
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Column(
        children: [
          Form(
            key: _formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TitlesTextWidget(
                  label: AppLocalizations.of(context)!.forget_password_title,
                  fontSize: WidgetConstants.subTitleFontSize * 1.5,
                ),
                SeparatorWidget(height: WidgetConstants.sepWidgetHeight * 2),
                SubtitleTextWidget(
                  label: AppLocalizations.of(
                    context,
                  )!.login_forget_password_txt,
                  fontSize: WidgetConstants.subTitleFontSize,
                ),
                SeparatorWidget(height: WidgetConstants.sepWidgetHeight * 2),
                TextFormField(
                  controller: _emailController,
                  focusNode: _emailFocusNode,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: CoreLocalizations.of(
                      context,
                    )!.input_hint_adress_email,
                    prefixIcon: const Icon(Icons.message_outlined),
                  ),
                  onFieldSubmitted: (value) {
                    FocusScope.of(context).requestFocus(_emailFocusNode);
                  },
                  validator: (value) {
                    return MyValidators.emailValidator(value);
                  },
                ),
                SeparatorWidget(height: WidgetConstants.sepWidgetHeight * 2),

                SeparatorWidget(height: WidgetConstants.sepWidgetHeight),

                ValidationButton(
                  fn: _resetFct,

                  buttonItem: WidgetInfo(
                    title: AppLocalizations.of(context)!.label_login,
                    enabled: true,
                    routeName: RouteConstants.LOGIN_ROUTE,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
