import '../../l10n/app_localizations.dart';
import '../api/api_exception.dart';

String messageFor(ApiException error) => switch (error) {
  NoConnectionException() => 'No connection. Check your network and try again.',
  UnauthorizedException() => 'Your session has expired. Please sign in again.',
  NotFoundException() => 'We could not find that. It may have been removed.',
  BadRequestException(:final message) => message,
  ServerException(:final status) =>
    'The server is having problems ($status). Try again in a moment.',
  BadResponseException() => 'The server sent something we could not read.',
};

/// Localized twin of [messageFor]. Known detail texts produced by our
/// own repositories are translated; unknown server details pass
/// through unchanged rather than being hidden.
String localizedMessageFor(AppLocalizations l, ApiException error) =>
    switch (error) {
      NoConnectionException() => l.errorNoConnection,
      UnauthorizedException() => l.errorUnauthorized,
      NotFoundException() => l.errorNotFound,
      BadRequestException(:final status, :final message) => _badRequestText(
        l,
        status,
        message,
      ),
      ServerException(:final status) => l.errorServer(status),
      BadResponseException() => l.errorBadResponse,
    };

String _badRequestText(AppLocalizations l, int status, String message) {
  if (message == 'Wrong username or password') {
    return l.wrongCredentials;
  }
  if (message.startsWith('The server rejected the request')) {
    return l.errorBadRequestFallback(status);
  }
  return message;
}
