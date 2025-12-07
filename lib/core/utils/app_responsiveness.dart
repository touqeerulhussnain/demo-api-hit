// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

import 'dprint.dart';

class AppResponsiveness {
  AppResponsiveness._internal();
  static final AppResponsiveness _intance = AppResponsiveness._internal();
  factory AppResponsiveness() => _intance;

  static bool isiPadMini = false;
  static bool isiPhoneNormal = true;
  static bool isiPhoneMini = false;
  static bool isiPadPro = false;

  static double ipadPro = 10;
  static double ipadMini = 5;
  static double mini = 0;

  static final MINI_SIZE = 400;
  static final NORMAL_SIZE = 600;
  static final IPAD_MINI_SIZE = 745;
  static final IPAD_PRO_SIZE = 400;

  static double setWidth(BuildContext context, {double width = 1}) {
    return MediaQuery.of(context).size.width * width;
  }

  static double setHeight(BuildContext context, {double height = 1}) {
    return MediaQuery.of(context).size.height * height;
  }

  static void initialize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < MINI_SIZE) {
      isiPhoneMini = true;
      isiPhoneNormal = false;
      isiPadMini = false;
      isiPadPro = false;
    } else if (width < NORMAL_SIZE) {
      isiPhoneMini = false;
      isiPhoneNormal = true;
      isiPadMini = false;
      isiPadPro = false;
    } else if (width <= IPAD_MINI_SIZE) {
      isiPhoneMini = false;
      isiPhoneNormal = false;
      isiPadMini = true;
      isiPadPro = false;
    } else {
      isiPhoneMini = false;
      isiPhoneNormal = false;
      isiPadMini = false;
      isiPadPro = true;
    }

    // isiPad = width >= 768;
    // isiPhoneNormal = width >= 375 && width < 768;
    // isiPhoneMini = width < 375;
  }

  static bool isIPadMiniSize() {
    return isiPadMini;
  }

  static bool isiPhoneMiniSize() {
    return isiPhoneMini;
  }

  static bool isIPadProSize() {
    return isiPadPro;
  }

  static double adjustSize(double currentSize) {
    if (isiPhoneMiniSize()) return currentSize + mini;
    if (isIPadMiniSize()) return currentSize + ipadMini;
    if (isIPadProSize()) return currentSize + ipadPro;
    return currentSize;
  }

  static double getSize({
    required double normal,
    double? iPadPro,
    double? mini,
    double? iPadMini,
  }) {
    if (isiPadPro && iPadPro != null) return iPadPro;
    if (isiPhoneMini && mini != null) return mini;
    if (isiPadMini && iPadMini != null) return iPadMini;
    return normal;
  }

  static double getDynamicSpace(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    // if (width < MINI_SIZE) {
    //   dprint("MINI_SIZE:$MINI_SIZE, Current width:$width, added space : 0");
    //   return 0;
    // } else if (width < NORMAL_SIZE) {
    //   dprint("NORMAL_SIZE:$NORMAL_SIZE, Current width:$width, added space : 0");
    //   return 0;
    // } else
    if (width <= IPAD_MINI_SIZE) {
      dprint(
        "IPAD_MINI_SIZE:$IPAD_MINI_SIZE, Current width:$width, added space : ${width * .1}",
      );
      return width * .1;
    } else if (width >= IPAD_MINI_SIZE) {
      dprint(
        "IPAD_PRO_SIZE:$width, Current width:$width, added space : ${width * .18}",
      );
      return width * .18;
    } else {
      return 0;
    }
  }

  static EdgeInsets getPadding({
    required EdgeInsets normal,
    EdgeInsets? iPadPro,
    EdgeInsets? mini,
    EdgeInsets? iPadMini,
  }) {
    if (isiPadPro && iPadPro != null) return iPadPro;
    if (isiPhoneMini && mini != null) return mini;
    if (isiPadMini && iPadMini != null) return iPadMini;
    return normal;
  }

  // static Widget getWidget({
  //   required Widget normal,
  //   Widget? iPad,
  //   Widget? mini,
  //   Widget? ipadPro,
  // }) {
  //   if ((isiPadMini && iPad != null) ||
  //       (isiPadPro && ipadPro == null && iPad != null)) {
  //     return iPad;
  //   }
  //   if (isiPhoneMini && mini != null) return mini;
  //   if (isiPadPro && ipadPro != null) return ipadPro;
  //   return normal;
  // }

  // static int getInt({
  //   required int normal,
  //   int? iPad,
  //   int? mini,
  //   int? ipadPro,
  // }) {
  //   if ((isiPad && iPad != null) ||
  //       (isiPhonePro && ipadPro == null && iPad != null)) {
  //     return iPad;
  //   }
  //   if (isiPhoneMini && mini != null) return mini;
  //   if (isiPhonePro && ipadPro != null) return ipadPro;
  //   return normal;
  // }

  // static bool isOnSmallDevice(BuildContext context) {
  //   var width = MediaQuery.of(context).size.width;
  //   if (width < MINI_SIZE) {
  //     return true;
  //   } else {
  //     return false;
  //   }
  // }
}
