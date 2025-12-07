import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loader_overlay/loader_overlay.dart';

showLoader(BuildContext context) {
  if (context.mounted) {
    context.loaderOverlay.show();
  }
}

hideLoader(BuildContext context) {
  if (context.mounted) {
    context.loaderOverlay.hide();
  }
}
