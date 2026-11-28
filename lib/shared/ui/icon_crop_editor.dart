import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'app_dialog.dart';

/// Limite del file sorgente, applicato anche prima della lettura nativa.
const iconSourceMaxBytes = 15 * 1024 * 1024;

/// Decodifica il primo fotogramma con aspect ratio originale e memoria limitata.
Future<ui.Image> decodeIconSource(Uint8List bytes) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
  ui.ImageDescriptor? descriptor;
  ui.Codec? codec;
  try {
    descriptor = await ui.ImageDescriptor.encoded(buffer);
    final ratio = math.min(
      1.0,
      1536 / math.max(descriptor.width, descriptor.height),
    );
    codec = await descriptor.instantiateCodec(
      targetWidth: math.max(1, (descriptor.width * ratio).round()),
      targetHeight: math.max(1, (descriptor.height * ratio).round()),
    );
    return (await codec.getNextFrame()).image;
  } finally {
    codec?.dispose();
    descriptor?.dispose();
    buffer.dispose();
  }
}

/// Esporta un quadrato sorgente in PNG 96×96 senza alterare l'alpha.
Future<Uint8List> encodeIconCrop(ui.Image source, Rect crop) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawImageRect(
    source,
    crop,
    const Rect.fromLTWH(0, 0, 96, 96),
    Paint()..filterQuality = FilterQuality.high,
  );
  final picture = recorder.endRecording();
  ui.Image? image;
  try {
    image = await picture.toImage(96, 96);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    if (data == null || data.lengthInBytes > 1024 * 1024) {
      throw const FormatException();
    }
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  } finally {
    image?.dispose();
    picture.dispose();
  }
}

/// Editor quadrato in memoria; possiede una copia del riferimento all'immagine.
class IconCropEditor extends StatefulWidget {
  /// L'immagine del chiamante resta di proprietà del chiamante.
  const IconCropEditor({super.key, required this.image});

  /// Sorgente già orientata dal decoder della piattaforma.
  final ui.Image image;

  @override
  State<IconCropEditor> createState() => _IconCropEditorState();
}

class _IconCropEditorState extends State<IconCropEditor> {
  late final ui.Image image = widget.image.clone();
  late Offset center = Offset(image.width / 2, image.height / 2);
  double zoom = 1;
  double startZoom = 1;
  Offset startCenter = Offset.zero;
  Offset startFocal = Offset.zero;
  bool busy = false;
  bool failed = false;

  double get baseSide => math.min(image.width, image.height).toDouble();
  double get side => baseSide / zoom;
  Rect get crop => Rect.fromCenter(center: center, width: side, height: side);

  void update(double value, Offset position) {
    zoom = value.clamp(1, 8);
    final half = side / 2;
    center = Offset(
      position.dx.clamp(half, image.width - half),
      position.dy.clamp(half, image.height - half),
    );
  }

  Future<void> confirm() async {
    setState(() => busy = true);
    // Mantiene vivo il riferimento anche se la route viene rimossa durante l'export.
    final source = image.clone();
    try {
      final bytes = await encodeIconCrop(source, crop);
      if (mounted && ModalRoute.isCurrentOf(context) == true) {
        Navigator.pop(context, bytes);
      }
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      source.dispose();
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() {
    image.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final extent = math.min(
      320.0,
      math.max(48.0, MediaQuery.sizeOf(context).width - 128),
    );
    return AppDialog(
      title: Text(l10n.iconCropTitle),
      body: Text(l10n.iconCropBody),
      content: SizedBox(
        width: extent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: extent,
              child: Semantics(
                label: l10n.iconCropBody,
                child: GestureDetector(
                  onScaleStart: busy
                      ? null
                      : (details) {
                          startZoom = zoom;
                          startCenter = center;
                          startFocal = details.localFocalPoint;
                        },
                  onScaleUpdate: busy
                      ? null
                      : (details) => setState(() {
                          final nextZoom = (startZoom * details.scale).clamp(
                            1.0,
                            8.0,
                          );
                          final anchor =
                              startCenter +
                              (startFocal - Offset(extent / 2, extent / 2)) *
                                  (baseSide / startZoom / extent);
                          update(
                            nextZoom,
                            anchor -
                                (details.localFocalPoint -
                                        Offset(extent / 2, extent / 2)) *
                                    (baseSide / nextZoom / extent),
                          );
                        }),
                  child: CustomPaint(
                    key: const ValueKey('icon-crop-preview'),
                    painter: _CropPainter(
                      image,
                      crop,
                      scheme.surfaceContainerHighest,
                      scheme.surface,
                    ),
                    size: Size.square(extent),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: l10n.iconCropZoomOut,
                  icon: const Icon(Icons.remove),
                  onPressed: busy || zoom <= 1
                      ? null
                      : () => setState(() => update(zoom / 1.25, center)),
                ),
                IconButton(
                  tooltip: l10n.iconCropZoomIn,
                  icon: const Icon(Icons.add),
                  onPressed: busy || zoom >= 8
                      ? null
                      : () => setState(() => update(zoom * 1.25, center)),
                ),
              ],
            ),
            if (failed)
              Semantics(
                liveRegion: true,
                child: Text(l10n.iconImportOutputError),
              ),
          ],
        ),
      ),
      actions: [
        AppDialogAction(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        AppDialogAction(
          onPressed: busy ? null : confirm,
          child: Text(l10n.iconCropConfirm),
        ),
      ],
    );
  }
}

class _CropPainter extends CustomPainter {
  _CropPainter(this.image, this.crop, this.background, this.alternate);
  final ui.Image image;
  final Rect crop;
  final Color background;
  final Color alternate;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = background);
    const cells = 12;
    final step = size.width / cells;
    for (var y = 0; y < cells; y++) {
      for (var x = 0; x < cells; x++) {
        if ((x + y).isEven) {
          canvas.drawRect(
            Rect.fromLTWH(x * step, y * step, step, step),
            Paint()..color = alternate,
          );
        }
      }
    }
    canvas.drawImageRect(
      image,
      crop,
      Offset.zero & size,
      Paint()..filterQuality = FilterQuality.high,
    );
  }

  @override
  bool shouldRepaint(_CropPainter oldDelegate) =>
      oldDelegate.crop != crop ||
      oldDelegate.image != image ||
      oldDelegate.background != background ||
      oldDelegate.alternate != alternate;
}
