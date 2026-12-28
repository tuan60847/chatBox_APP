import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:dio/dio.dart';

String mapDioErrorToMessage(DioException e, AppLocalizations l10n) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.connectionError) {
    return l10n.networkConnectionError;
  }

  if (e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.sendTimeout) {
    return l10n.networkTimeoutError;
  }

  if (e.type == DioExceptionType.badResponse || e.response != null) {
    final responseData = e.response?.data;

    if (responseData is Map<String, dynamic>) {
      final msg = responseData['message'];

      if (msg is String) return msg;

      if (msg is List && msg.isNotEmpty) {
        return msg.first.toString();
      }
    }
  }

  switch (e.response?.statusCode) {
    case 400:
      return l10n.invalidRequest;
    case 401:
      return l10n.sessionExpired;
    case 403:
      return l10n.permissionDenied;
    case 404:
      return l10n.dataNotFound;
    case 500:
      return l10n.serverError;
    default:
      return l10n.genericError;
  }
}
