import 'package:event_c15_app/core/app_dialogs/app_dialogs.dart';
import 'package:event_c15_app/core/app_routes/routes.dart';
import 'package:event_c15_app/modules/auth/data/fireabse_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isShow = true;

  bool isLoading = false;
  Future<void> createAccount(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    isLoading = true;
    notifyListeners();
    try {
      UserCredential? credential = await AuthFirebaseManager.createAccount(
          emailController.text, passwordController.text, nameController.text);
      if (credential != null) {
        AppDialogs.show(context, "Welcome");
      }
    } catch (e) {
      AppDialogs.show(context, e.toString(), type: DialogType.error);
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    // if(!formKey.currentState!.validate()){
    //   return;
    // }
    isLoading = true;
    notifyListeners();
    try {
      UserCredential? credential = await AuthFirebaseManager.login(
          emailController.text, passwordController.text);
      if (credential != null) {
        isLoading = false;
        notifyListeners();
        AppDialogs.show(
          context,
          "Welcome , ${credential.user?.displayName}",
          onSuccess: () {
            Navigator.pushReplacementNamed(context, AppRoutes.navigationLayout);
          },
        );
      }
    } catch (e) {
      AppDialogs.show(context, e.toString(), type: DialogType.error);
      isLoading = false;
      notifyListeners();
    }
  }
}
