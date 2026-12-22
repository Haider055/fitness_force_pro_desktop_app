import 'dart:async';
import 'dart:convert';

import 'package:fitness_force_desktop_app/services/FingerprintService.dart';

/// Simulates a fingerprint scanner so the full enrollment UI/flow can be
/// built and tested before real scanner hardware is available.
///
/// Swap this out for `ZkFingerprintService` (Phase 2, once the ZKTeco SDK is
/// installed) by changing `createFingerprintService()` below — nothing else
/// in the app needs to change.
class MockFingerprintService implements FingerprintService {
  final StreamController<FingerprintScanState> _controller =
      StreamController<FingerprintScanState>.broadcast();
  bool _cancelled = false;

  @override
  Stream<FingerprintScanState> get stateStream => _controller.stream;

  @override
  Future<bool> init() async {
    _controller.add(
      const FingerprintScanState(FingerprintScanStatus.initializing),
    );
    await Future.delayed(const Duration(milliseconds: 300));
    _controller.add(const FingerprintScanState(FingerprintScanStatus.idle));
    return true;
  }

  @override
  Future<String?> enroll() async {
    _cancelled = false;
    final List<String> captures = [];

    for (int i = 1; i <= FingerprintScanState.requiredCaptures; i++) {
      _controller.add(
        FingerprintScanState(
          FingerprintScanStatus.waitingForFinger,
          captureIndex: i - 1,
          message: "Place finger on the scanner ($i/3)",
        ),
      );
      await Future.delayed(const Duration(milliseconds: 900));
      if (_cancelled) {
        _controller.add(
          const FingerprintScanState(FingerprintScanStatus.cancelled),
        );
        return null;
      }

      captures.add(
        base64Encode(
          utf8.encode(
            "mock-capture-$i-${DateTime.now().microsecondsSinceEpoch}",
          ),
        ),
      );
      _controller.add(
        FingerprintScanState(
          FingerprintScanStatus.captured,
          captureIndex: i,
          message: i < FingerprintScanState.requiredCaptures
              ? "Lift finger and place again"
              : "Last scan captured",
        ),
      );
      await Future.delayed(const Duration(milliseconds: 500));
    }

    _controller.add(
      const FingerprintScanState(
        FingerprintScanStatus.merging,
        captureIndex: FingerprintScanState.requiredCaptures,
        message: "Building fingerprint template...",
      ),
    );
    await Future.delayed(const Duration(milliseconds: 700));

    final String template = base64Encode(utf8.encode(captures.join('|')));
    _controller.add(
      const FingerprintScanState(
        FingerprintScanStatus.enrolled,
        captureIndex: FingerprintScanState.requiredCaptures,
        message: "Fingerprint enrolled",
      ),
    );
    return template;
  }

  @override
  void cancel() {
    _cancelled = true;
  }

  @override
  void dispose() {
    _controller.close();
  }
}

/// Single place that decides which [FingerprintService] implementation the
/// app uses. Phase 2 flips this to `ZkFingerprintService()` once real
/// scanner hardware + the ZKTeco SDK are set up.
FingerprintService createFingerprintService() => MockFingerprintService();
