import 'package:flutter/material.dart';

enum ToastType { success, warning, error, info }

class ToastService {
  ToastService._privateConstructor();
  static final ToastService instance = ToastService._privateConstructor();

  void showToast(
    BuildContext context,
    String message, {
    ToastType type = ToastType.info,
    Duration duration = const Duration(seconds: 3),
    double topOffset = 50,
    double horizontalPadding = 10,
  }) {
    Color bgColor;

    switch (type) {
      case ToastType.success:
        bgColor = Colors.green.shade600;
        break;
      case ToastType.warning:
        bgColor = Colors.orange.shade700;
        break;
      case ToastType.error:
        bgColor = Colors.red.shade700;
        break;
      case ToastType.info:
        bgColor = Colors.blue.shade700;
        break;
    }

    final overlay = Overlay.of(context);

    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + topOffset,
        left: horizontalPadding,
        right: horizontalPadding,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(5), // no rounded corners
            ),
            child: Text(
              message,
              style: const TextStyle(color: Colors.white, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(duration, () {
      overlayEntry.remove();
    });
  }

  void success(BuildContext context, String msg) =>
      showToast(context, msg, type: ToastType.success);
  void warning(BuildContext context, String msg) =>
      showToast(context, msg, type: ToastType.warning);
  void error(BuildContext context, String msg) =>
      showToast(context, msg, type: ToastType.error);
  void info(BuildContext context, String msg) =>
      showToast(context, msg, type: ToastType.info);
}
