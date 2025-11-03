import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_app/core/error/error_handler.dart';

class AppErrorObserver extends ProviderObserver {
  @override
  void didUpdateProvider(
    ProviderBase provider,
    Object? previousValue,
    Object? newValue,
    ProviderContainer container,
  ) {
    if (newValue is AsyncError) {
      ErrorHandler.handle(container, newValue.error, newValue.stackTrace);
    }
  }
}
