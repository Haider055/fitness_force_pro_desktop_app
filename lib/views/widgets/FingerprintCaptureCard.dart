import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/services/FingerprintService.dart';
import 'package:fitness_force_desktop_app/services/MockFingerprintService.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:flutter/material.dart';

/// Drives a [FingerprintService] and shows scan progress, so any screen that
/// needs to enroll a fingerprint (member registration today; attendance/
/// lookup later) can drop this in without knowing about the device layer.
class FingerprintCaptureCard extends StatefulWidget {
  /// Called with the base64 template once enrollment succeeds, or null if
  /// the user clears/redoes the scan.
  final ValueChanged<String?> onTemplateChanged;

  const FingerprintCaptureCard({super.key, required this.onTemplateChanged});

  @override
  State<FingerprintCaptureCard> createState() => _FingerprintCaptureCardState();
}

class _FingerprintCaptureCardState extends State<FingerprintCaptureCard> {
  late final FingerprintService _service;
  FingerprintScanState _state = const FingerprintScanState(
    FingerprintScanStatus.idle,
  );
  String? _template;
  bool _scanning = false;

  @override
  void initState() {
    super.initState();
    _service = createFingerprintService();
    _service.stateStream.listen((state) {
      if (mounted) setState(() => _state = state);
    });
    _service.init();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  Future<void> _startScan() async {
    setState(() {
      _scanning = true;
      _template = null;
    });
    widget.onTemplateChanged(null);
    final template = await _service.enroll();
    if (!mounted) return;
    setState(() {
      _scanning = false;
      _template = template;
    });
    widget.onTemplateChanged(template);
  }

  void _clear() {
    setState(() {
      _template = null;
      _state = const FingerprintScanState(FingerprintScanStatus.idle);
    });
    widget.onTemplateChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    final bool enrolled = _template != null;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radius),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color:
                      (enrolled
                              ? const Color(MyColors.successColor)
                              : const Color(MyColors.themeColor))
                          .withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.fingerprint,
                  size: 26,
                  color: enrolled
                      ? const Color(MyColors.successColor)
                      : const Color(MyColors.themeColor),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadingTextW600(
                      text: "Fingerprint",
                      centerAlign: false,
                      size: 15,
                      color: MyColors.black,
                    ),
                    Headingdescription(
                      text: _statusText(enrolled),
                      centerAlign: false,
                      size: 12.5,
                      color: MyColors.grayColor2,
                    ),
                  ],
                ),
              ),
              if (!_scanning)
                TextButton(
                  onPressed: enrolled ? _clear : _startScan,
                  child: HeadingTextW500(
                    text: enrolled ? "Re-scan" : "Start Scan",
                    centerAlign: false,
                    size: 13.5,
                    color: MyColors.themeColor,
                  ),
                ),
            ],
          ),
          if (_scanning) ...[
            const SizedBox(height: 14),
            Row(
              children: List.generate(FingerprintScanState.requiredCaptures, (
                i,
              ) {
                final bool done = i < _state.captureIndex;
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(
                      right: i == FingerprintScanState.requiredCaptures - 1
                          ? 0
                          : 6,
                    ),
                    height: 6,
                    decoration: BoxDecoration(
                      color: done
                          ? const Color(MyColors.themeColor)
                          : const Color(MyColors.borderColor),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const SizedBox(
                  height: 14,
                  width: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(MyColors.themeColor),
                  ),
                ),
                const SizedBox(width: 8),
                Headingdescription(
                  text: _state.message ?? "Scanning...",
                  centerAlign: false,
                  size: 12.5,
                  color: MyColors.grayColor2,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    _service.cancel();
                    setState(() => _scanning = false);
                  },
                  child: const HeadingTextW500(
                    text: "Cancel",
                    centerAlign: false,
                    size: 12.5,
                    color: MyColors.redColor,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _statusText(bool enrolled) {
    if (enrolled) return "Enrolled — will be saved with this member";
    switch (_state.status) {
      case FingerprintScanStatus.deviceNotFound:
        return "No scanner detected";
      case FingerprintScanStatus.error:
        return _state.message ?? "Scan failed, try again";
      default:
        return "Optional — scan 3 times to enroll";
    }
  }
}
