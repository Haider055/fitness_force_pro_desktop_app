/// Abstraction over a fingerprint scanner device, so the UI (and the rest of
/// the app) never depends on which physical scanner/SDK is behind it.
///
/// Enrollment follows the standard 3-scan pattern most fingerprint SDKs use
/// (including ZKTeco's ZKFinger SDK): the same finger is captured three times
/// and the device/SDK merges those captures into one robust template.
library;

enum FingerprintScanStatus {
  idle,
  initializing,
  deviceNotFound,
  waitingForFinger,
  captured,
  merging,
  enrolled,
  cancelled,
  error,
}

class FingerprintScanState {
  final FingerprintScanStatus status;

  /// How many of the 3 required captures have completed (0-3).
  final int captureIndex;
  final String? message;

  const FingerprintScanState(
    this.status, {
    this.captureIndex = 0,
    this.message,
  });

  static const int requiredCaptures = 3;
}

abstract class FingerprintService {
  /// Emits progress while a scan/enroll is in flight.
  Stream<FingerprintScanState> get stateStream;

  /// Opens the device (or, for the mock, simulates doing so).
  Future<bool> init();

  /// Drives the full 3-capture enrollment and returns a base64-encoded
  /// fingerprint template on success, or null if cancelled/failed.
  Future<String?> enroll();

  /// Aborts an in-progress enroll() call.
  void cancel();

  void dispose();
}
