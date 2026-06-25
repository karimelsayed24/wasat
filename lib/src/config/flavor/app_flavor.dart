import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The two product flavors built from this single codebase.
enum AppFlavor { user, provider }

/// Resolves and exposes the active flavor.
///
/// Uses Flutter's built-in [appFlavor] constant, which is populated
/// automatically when the app is launched with `--flavor user|provider`.
/// No separate `main_*.dart` entrypoints are required.
class FlavorConfig {
  FlavorConfig._();

  static AppFlavor current = AppFlavor.user;

  /// Call once at startup (before runApp).
  static AppFlavor resolve() {
    switch (appFlavor) {
      case 'provider':
        current = AppFlavor.provider;
        break;
      case 'user':
      default:
        current = AppFlavor.user;
    }
    return current;
  }

  static bool get isProvider => current == AppFlavor.provider;
  static bool get isUser => current == AppFlavor.user;

  /// Display name per flavor.
  static String get appTitle => isProvider ? 'Wasat Provider' : 'Wasat';
}
