import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:dio/dio.dart';

String mapDioErrorToMessage(DioException e, AppLocalizations l10n) {
  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.connectionError) {
    return l10n.connectionError;
  }

  if (e.type == DioExceptionType.receiveTimeout ||
      e.type == DioExceptionType.sendTimeout) {
    return l10n.slowNetwork;
  }

  if (e.type == DioExceptionType.badResponse || e.response != null) {
    final responseData = e.response?.data;

    if (responseData is Map<String, dynamic>) {
      final msg = responseData['message'];
      if (msg is String) return msg;

      if (msg is List && msg.isNotEmpty) return msg.first.toString();
    }
  }

  final statusCode = e.response?.statusCode;
  switch (statusCode) {
    case 400:
      return l10n.badRequest;
    case 401:
      return l10n.sessionExpired;
    case 403:
      return l10n.forbidden;
    case 404:
      return l10n.notFound;
    case 500:
      return l10n.serverError;
    default:
      return l10n.unknownError;
  }
}
