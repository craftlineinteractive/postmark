import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';

import '../data/settings_store.dart';

/// Why something with Google Drive did not work.
sealed class DriveFailure implements Exception {
  const DriveFailure([this.cause]);

  final Object? cause;

  @override
  String toString() => '$runtimeType: $cause';
}

class DriveOffline extends DriveFailure {
  const DriveOffline([super.cause]);
}

class DriveFull extends DriveFailure {
  const DriveFull([super.cause]);
}

/// The user must connect again.
class DriveAccessLost extends DriveFailure {
  const DriveAccessLost([super.cause]);
}

/// This build has no Google Cloud client id.
class DriveNotSetUp extends DriveFailure {
  const DriveNotSetUp();
}

class DriveUnknown extends DriveFailure {
  const DriveUnknown([super.cause]);
}

/// The user's Google account and its permission for Drive.
abstract interface class DriveAccount {
  Future<String?> email();

  /// Asks the user. Null if they changed their mind.
  Future<String?> connect();

  /// A key to Drive, without ever asking. Null when the user must be asked.
  Future<String?> token();

  /// Google did not accept [token]; the next one must be new.
  Future<void> refuse(String token);

  /// Forgets the account on this phone. The user's backups stay in Drive.
  Future<void> disconnect();
}

/// While the client id in `config.dart` is empty.
class UnconfiguredAccount implements DriveAccount {
  @override
  Future<String?> email() async => null;
  @override
  Future<String?> connect() async => throw const DriveNotSetUp();
  @override
  Future<String?> token() async => null;
  @override
  Future<void> refuse(String token) async {}
  @override
  Future<void> disconnect() async {}
}

class GoogleAccount implements DriveAccount {
  GoogleAccount(this._settings, {required this.serverClientId});

  /// Only the files Postmark makes itself.
  static const scopes = ['https://www.googleapis.com/auth/drive.file'];

  final SettingsStore _settings;
  final String serverClientId;
  Future<void>? _ready;

  Future<void> _start() async {
    try {
      await (_ready ??= GoogleSignIn.instance.initialize(serverClientId: serverClientId));
    } catch (_) {
      _ready = null;
      rethrow;
    }
  }

  @override
  Future<String?> email() async => _settings.driveEmail;

  @override
  Future<String?> connect() async {
    try {
      await _start();
      final user = await GoogleSignIn.instance.authenticate(scopeHint: scopes);
      await user.authorizationClient.authorizeScopes(scopes);
      return _settings.driveEmail = user.email;
    } on GoogleSignInException catch (e) {
      // Google also reports some mistakes in the setup as "canceled".
      if (kDebugMode) debugPrint('sign-in: $e');
      if (e.code == GoogleSignInExceptionCode.canceled || e.code == GoogleSignInExceptionCode.interrupted) return null;
      throw _named(e);
    }
  }

  @override
  Future<String?> token() async {
    final email = _settings.driveEmail;
    if (email == null) return null;
    try {
      await _start();
      final answer = await GoogleSignInPlatform.instance.clientAuthorizationTokensForScopes(
        ClientAuthorizationTokensForScopesParameters(
          request: AuthorizationRequestDetails(scopes: scopes, userId: null, email: email, promptIfUnauthorized: false),
        ),
      );
      return answer?.accessToken;
    } on GoogleSignInException catch (e) {
      if (kDebugMode) debugPrint('sign-in: $e');
      throw _named(e);
    }
  }

  /// Google Play services tells of a missing network only as "7: ".
  static DriveFailure _named(GoogleSignInException e) =>
      RegExp(r'(^|\s)7:|NETWORK_ERROR|network', caseSensitive: false).hasMatch('${e.description} ${e.details}')
          ? DriveOffline(e)
          : DriveUnknown(e);

  @override
  Future<void> refuse(String token) =>
      GoogleSignIn.instance.authorizationClient.clearAuthorizationToken(accessToken: token);

  @override
  Future<void> disconnect() async {
    _settings.driveEmail = null;
    try {
      await _start();
      await GoogleSignIn.instance.signOut();
    } on GoogleSignInException catch (e) {
      debugPrint('sign-out: $e');
    }
  }
}
