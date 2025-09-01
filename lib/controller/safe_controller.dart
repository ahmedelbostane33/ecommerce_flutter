import 'package:flutter/material.dart';

class SafeTextController {
  static TextEditingController ensure(TextEditingController? controller) {
    return controller ?? TextEditingController();
  }

  static void dispose(TextEditingController? controller) {
    // ignore: invalid_use_of_protected_member
    if (controller?.hasListeners ?? false) {
      controller?.dispose();
    }
  }
}
