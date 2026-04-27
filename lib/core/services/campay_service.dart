import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Service that communicates with the Campay REST API for Mobile Money payments.
/// API Docs: https://demo.campay.net/api-docs/
///
/// Flow:
/// 1. getToken()        → authenticate & get a Bearer token
/// 2. requestPayment()  → push a USSD prompt to the user's phone
/// 3. checkStatus()     → poll until SUCCESSFUL or FAILED
class CampayService {
  // ── Sandbox credentials ────────────────────────────────
  // ⚠️ For production, move these to a secure backend or .env file.
  static const String _baseUrl = 'https://demo.campay.net/api';
  static const String _appUsername =
      'iQKl00GnoU0-2ZTTNOAcDlLmnHUwXHp5hGqy0jOxjcmqlkTmZGSnCWWiXgUUCRKoWMikrK-EDm4beRfCcyUykg';
  static const String _appPassword =
      '1mLxE5E3zlpcqJoDta1Dxxnxo4A0a66JAJYH0ResIP_iFVdqiRNpOptTMEYS5L348QIO2O7iLGu2-PnGv34k4g';

  static final Dio _dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    headers: {'Content-Type': 'application/json'},
  ));

  /// Step 1: Exchange username/password for a Bearer token.
  static Future<String?> getToken() async {
    try {
      final response = await _dio.post('/token/', data: {
        'username': _appUsername,
        'password': _appPassword,
      });

      final token = response.data['token'] as String?;
      debugPrint('💳 [Campay] Token obtained: ${token?.substring(0, 10)}...');
      return token;
    } catch (e) {
      debugPrint('❌ [Campay] getToken error: $e');
      return null;
    }
  }

  /// Step 2: Request a payment — this pushes a USSD prompt to the user's phone.
  ///
  /// [phoneNumber] — full international format, e.g. "237677777777"
  /// [amount]      — integer amount in XAF, e.g. 500
  ///
  /// Returns a map with 'reference' and 'ussd_code' on success.
  static Future<Map<String, dynamic>?> requestPayment({
    required String token,
    required String phoneNumber,
    required int amount,
    String description = 'E-Commerce Order Payment',
    String? externalReference,
  }) async {
    try {
      final response = await _dio.post(
        '/collect/',
        data: {
          'amount': amount.toString(),
          'currency': 'XAF',
          'from': phoneNumber,
          'description': description,
          'external_reference': externalReference ?? '',
        },
        options: Options(headers: {
          'Authorization': 'Token $token',
        }),
      );

      debugPrint('💳 [Campay] Payment requested: ${response.data}');
      return response.data as Map<String, dynamic>?;
    } on DioException catch (e) {
      debugPrint('❌ [Campay] requestPayment error: ${e.response?.statusCode}');
      debugPrint('❌ [Campay] Error details: ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('❌ [Campay] requestPayment unknown error: $e');
      return null;
    }
  }

  /// Step 3: Check the transaction status by reference.
  ///
  /// Returns the full transaction object containing 'status':
  /// - "PENDING"    → user hasn't entered PIN yet
  /// - "SUCCESSFUL" → money deducted, payment confirmed
  /// - "FAILED"     → user rejected or timeout
  static Future<Map<String, dynamic>?> checkStatus({
    required String token,
    required String reference,
  }) async {
    try {
      final response = await _dio.get(
        '/transaction/$reference/',
        options: Options(headers: {
          'Authorization': 'Token $token',
        }),
      );

      debugPrint('💳 [Campay] Status check: ${response.data}');
      return response.data as Map<String, dynamic>?;
    } catch (e) {
      debugPrint('❌ [Campay] checkStatus error: $e');
      return null;
    }
  }

  /// Convenience: Polls checkStatus every [interval] until the transaction
  /// resolves to SUCCESSFUL or FAILED, or until [timeout] is reached.
  ///
  /// Returns the final status string: "SUCCESSFUL", "FAILED", or "TIMEOUT".
  static Future<String> pollUntilResolved({
    required String token,
    required String reference,
    Duration interval = const Duration(seconds: 4),
    Duration timeout = const Duration(seconds: 120),
  }) async {
    final stopwatch = Stopwatch()..start();

    while (stopwatch.elapsed < timeout) {
      await Future.delayed(interval);

      final result = await checkStatus(token: token, reference: reference);
      if (result == null) continue;

      final status = (result['status'] as String?)?.toUpperCase() ?? '';
      debugPrint('💳 [Campay] Poll → $status (${stopwatch.elapsed.inSeconds}s)');

      if (status == 'SUCCESSFUL') return 'SUCCESSFUL';
      if (status == 'FAILED') return 'FAILED';
      // PENDING → keep polling
    }

    return 'TIMEOUT';
  }
}
