import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class CustomBtnWidget extends StatelessWidget {
  final bool isLoading;
  final void Function()? onPressed;
  final String text;
  const CustomBtnWidget(
      {super.key, this.isLoading = false, required this.onPressed,required this.text});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: CupertinoButton(
        disabledColor: AppColors.primaryColor,
        color: AppColors.primaryColor,
        onPressed: isLoading ? null : onPressed,
        child: AnimatedCrossFade(
            firstChild: SizedBox(
                width: 80,
                child: CupertinoActivityIndicator(
                  color: Colors.white,
                )),
            secondChild: Center(
              child: Text(
                text,
                style: TextStyle(color: Colors.white),
              ),
            ),
            crossFadeState: isLoading
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            duration: Duration(milliseconds: 300)),
      ),
    );
  }
}
