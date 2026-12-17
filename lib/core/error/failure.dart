enum FailureType {
  network,
  timeout,
  unauthorized,
  rateLimited,
  server,
  requestRejected,
  invalidResponse,
  storage,
  configuration,
  unexpected,
}

final class Failure implements Exception {
  final FailureType type;

  const Failure(this.type);
}
