import '../utils/app_dailog.dart';
import '/core/exceptions/app_exceptions.dart';

void globalHandleError(AppException error, {bool barrierDismissible = true}) {
  _showDialog('Connection Error', error.message, onOkay: error.onOkay);
}

void _showDialog(
  String title,
  String? message, {
  Function()? onOkay,
  bool barrierDismissible = true,
}) {
  AppDialog.defaultGetxDialog(
    title: title,
    barrierDismissible: barrierDismissible,
    middleText: message ?? "Something went wrong",
    onConfirm: onOkay,
  );
}
