import 'dart:async';

import 'package:camera/camera.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/room_image.dart';
import '../room_draft.dart';
import 'step_title.dart';

/// Opens the camera and takes a picture every few seconds while the caregiver
/// walks around the room.
class ScanStep extends StatefulWidget {
  const ScanStep({super.key, required this.draft, required this.onChanged});

  static const shots = 8;

  final RoomDraft draft;
  final VoidCallback onChanged;

  @override
  State<ScanStep> createState() => _ScanStepState();
}

class _ScanStepState extends State<ScanStep> with WidgetsBindingObserver {
  CameraController? _camera;
  Timer? _timer;
  String? _problem;
  bool _busy = false;
  bool _starting = false;

  int get _taken => widget.draft.scanned.length;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_starting) return; // The permission question pauses the app briefly.
    if (state == AppLifecycleState.paused) {
      _stop();
      if (mounted) setState(() {});
    } else if (state == AppLifecycleState.resumed && _camera == null) {
      _start();
    }
  }

  Future<void> _start() async {
    _starting = true;
    setState(() => _problem = null);
    CameraController? camera;
    try {
      final cameras = await availableCameras();
      final back = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      camera = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
      );
      await camera.initialize();
      await camera.setFlashMode(FlashMode.off);
      if (!mounted) {
        await camera.dispose();
        return;
      }
      setState(() => _camera = camera);
      _timer = Timer.periodic(const Duration(seconds: 3), (_) => _capture());
    } catch (error) {
      await camera?.dispose();
      if (mounted) {
        setState(
          () => _problem =
              'The camera could not open. Please allow camera access, then '
              'try again.',
        );
      }
    } finally {
      _starting = false;
    }
  }

  Future<void> _capture() async {
    final camera = _camera;
    if (camera == null || _busy || _taken >= ScanStep.shots) return;
    _busy = true;
    try {
      final photo = await camera.takePicture();
      if (!mounted) return;
      widget.draft.scanned = [...widget.draft.scanned, photo.path];
      widget.onChanged();
    } catch (error) {
      debugPrint('Could not take a picture: $error');
    } finally {
      _busy = false;
    }
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    _camera?.dispose();
    _camera = null;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _camera;
    final done = _taken >= ScanStep.shots;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const StepTitle(
          title: 'Walk slowly around the room',
          subtitle: 'Move your phone gently. We’ll do the rest.',
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: AspectRatio(
            aspectRatio: 3 / 4,
            child: ColoredBox(
              color: const Color(0xFF15221B),
              child: camera != null
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            // The camera reports its size sideways.
                            width: camera.value.previewSize!.height,
                            height: camera.value.previewSize!.width,
                            child: CameraPreview(camera),
                          ),
                        ),
                        const CustomPaint(painter: _BracketsPainter()),
                        Align(
                          alignment: const Alignment(0, 0.9),
                          child: _Hint(
                            done ? 'That’s enough, well done' : 'Turn slowly',
                          ),
                        ),
                      ],
                    )
                  : Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: _problem == null
                            ? const CircularProgressIndicator(
                                color: AppColors.white,
                              )
                            : Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _problem!,
                                    textAlign: TextAlign.center,
                                    style: AppText.body(color: AppColors.white),
                                  ),
                                  const SizedBox(height: 12),
                                  FilledButton(
                                    onPressed: _start,
                                    child: const Text('Try again'),
                                  ),
                                ],
                              ),
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            SizedBox.square(
              dimension: 56,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: (_taken / ScanStep.shots).clamp(0, 1),
                    strokeWidth: 4,
                    color: AppColors.sage,
                    backgroundColor: AppColors.border,
                  ),
                  Center(
                    child: Text(
                      '${(_taken * 100 / ScanStep.shots).clamp(0, 100).round()}%',
                      style: AppText.body(size: 14, weight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    done ? 'All done' : 'Scanning...',
                    style: AppText.body(weight: FontWeight.w600),
                  ),
                  Text(
                    '$_taken of ${ScanStep.shots} pictures taken',
                    style: AppText.body(size: 14, color: AppColors.softText),
                  ),
                ],
              ),
            ),
            if (_taken > 0)
              TextButton(
                onPressed: () {
                  widget.draft.scanned = [];
                  widget.onChanged();
                },
                child: const Text('Start again'),
              ),
          ],
        ),
        if (_taken > 0) ...[
          const SizedBox(height: 12),
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _taken,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: RoomImage(
                  widget.draft.scanned[i],
                  width: 64,
                  height: 64,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        AppCard(
          radius: 18,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(LucideIcons.lightbulb, color: AppColors.terracotta),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Good light helps. Open the curtains if you can.',
                  style: AppText.body(size: 14, weight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const ShapeDecoration(
        color: AppColors.cream,
        shape: StadiumBorder(),
      ),
      child: Text(text, style: AppText.body(size: 14)),
    );
  }
}

class _BracketsPainter extends CustomPainter {
  const _BracketsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    const inset = 18.0;
    const arm = 32.0;
    for (final (corner, dx, dy) in [
      (const Offset(inset, inset), 1.0, 1.0),
      (Offset(size.width - inset, inset), -1.0, 1.0),
      (Offset(inset, size.height - inset), 1.0, -1.0),
      (Offset(size.width - inset, size.height - inset), -1.0, -1.0),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(corner.dx + arm * dx, corner.dy)
          ..lineTo(corner.dx, corner.dy)
          ..lineTo(corner.dx, corner.dy + arm * dy),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_BracketsPainter oldDelegate) => false;
}
