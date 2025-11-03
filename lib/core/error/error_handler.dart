import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_app/global_providers/navigator_key_provider.dart';

class ErrorHandler {
  static void handle(ProviderContainer container, Object error,
      [StackTrace? stack]) {
    final context = container.read(navigatorKeyProvider).currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }
}
