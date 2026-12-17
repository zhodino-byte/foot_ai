import 'package:foot_ai/core/error/failure.dart';

String failureMessage(FailureType type) {
  return switch (type) {
    FailureType.network => 'Check your internet connection.',
    FailureType.timeout => 'The request timed out. Please try again.',
    FailureType.unauthorized =>
      'Invalid API credentials or insufficient permissions.',
    FailureType.rateLimited => 'Too many requests. Please try again later.',
    FailureType.server => 'The server is temporarily unavailable.',
    FailureType.requestRejected => 'The request could not be processed.',
    FailureType.invalidResponse => 'The coach returned an invalid response.',
    FailureType.storage => 'Unable to access your saved drills.',
    FailureType.configuration => 'Please configure your API credentials.',
    FailureType.unexpected => 'Something went wrong.',
  };
}
