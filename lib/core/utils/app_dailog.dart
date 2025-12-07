import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widget/custom_elevated_button.dart';
import '/core/constants/app_colors.dart';
import '/core/constants/app_styles.dart';
import 'app_responsiveness.dart';

class AppDialog {
  static void defaultDialog({
    String title = "Alert",
    required Widget middle,
    String confirmText = "OK",
    VoidCallback? onConfirm,
    required BuildContext context,
    required List<CupertinoDialogAction> actions,
    String? cancelText,
    VoidCallback? onCancel,
    bool barrierDismissible = true,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          insetPadding: EdgeInsets.symmetric(horizontal: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
             ],
          ),
        );
      },
    );
  }

  static void defaultGetxDialog({
    String title = "Alert",
    String? middleText,
    String confirmText = "OK",
    VoidCallback? onConfirm,
    String? cancelText,
    VoidCallback? onCancel,
    bool barrierDismissible = true,
  }) {
    // Get.dialog(Container(height: 100,width: 100,color: AppColors.blue,));
    Get.defaultDialog(
      titlePadding: EdgeInsets.only(top: 20, left: 20, right: 20),
      title: title,
      middleText: middleText ?? "Something happened!",
      barrierDismissible: barrierDismissible,
      radius: 10,
      titleStyle: AppStyles.primaryStyle(context: Get.context!),
      middleTextStyle: AppStyles.secondaryStyle(context: Get.context!),
      contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      textConfirm: confirmText,
      confirmTextColor: AppColors.white,
      backgroundColor: AppColors.white,
      textCancel: cancelText,
      actions: [
        // CupertinoDialogAction(child: Text("adsf"),onPressed: (){},)
      ],

      confirm: SizedBox(
        width: AppResponsiveness.setWidth(Get.context!, width: .6),
        child: CustomElevatedButton(
          isExpanded: true,
          title: "OK",
          backgroundColor: AppColors.black,
          onPress: () {
            if (onConfirm == null) Get.back();
            if (onConfirm != null) onConfirm();
          },
        ),
      ),

      onCancel: onCancel,
    );
  }
}
