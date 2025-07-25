import 'package:flutter/material.dart';

class AppDialogs {
  static show(
    BuildContext context,
    String title, {
    DialogType type = DialogType.success,
    VoidCallback? onSuccess,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        action: SnackBarAction(
          textColor: Colors.white,
          label: "Ok",
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            onSuccess?.call();
          },
        ),
        backgroundColor: type == DialogType.success ? Colors.green : Colors.red,
        shape: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(16)),
        behavior: SnackBarBehavior.floating,
        content: Text(title)));
  }
}

enum DialogType { error, success }
