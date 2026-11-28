import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/shared/ui/icon_crop_editor.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'rettangolo: ritaglio quadrato 96×96 senza distorsione e con alpha',
    () async {
      final recorder = ui.PictureRecorder();
      final canvas = ui.Canvas(recorder);
      // Una sorgente 200×100: il centro contiene un quadrato 50×50 traslucido.
      canvas.drawRect(
        const ui.Rect.fromLTWH(75, 25, 50, 50),
        ui.Paint()..color = const ui.Color(0x80FF0000),
      );
      final picture = recorder.endRecording();
      final source = await picture.toImage(200, 100);
      picture.dispose();
      final bytes = await encodeIconCrop(
        source,
        const ui.Rect.fromLTWH(50, 0, 100, 100),
      );
      source.dispose();
      final codec = await ui.instantiateImageCodec(bytes);
      final result = (await codec.getNextFrame()).image;
      codec.dispose();
      try {
        expect(result.width, 96);
        expect(result.height, 96);
        expect(bytes.length, lessThan(1024 * 1024));
        final rgba = (await result.toByteData())!;
        int alpha(int x, int y) => rgba.getUint8((y * 96 + x) * 4 + 3);
        expect(alpha(0, 0), 0);
        expect(alpha(48, 48), closeTo(128, 1));
        // Il quadrato resta 48×48; lo schiacciamento lo renderebbe 24×48.
        expect(alpha(25, 48), greaterThan(120));
        expect(alpha(48, 25), greaterThan(120));
        expect(alpha(22, 48), 0);
        expect(alpha(48, 22), 0);
      } finally {
        result.dispose();
      }
    },
  );

  test('anteprima di una foto 4000×3000 limitata a 1536×1152', () async {
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder);
    final picture = recorder.endRecording();
    final source = await picture.toImage(4000, 3000);
    picture.dispose();
    final encoded = (await source.toByteData(format: ui.ImageByteFormat.png))!;
    source.dispose();
    final result = await decodeIconSource(encoded.buffer.asUint8List());
    expect(result.width, 1536);
    expect(result.height, 1152);
    result.dispose();
  });

  test('sorgente PNG oltre 1 MB accettata prima del ritaglio', () async {
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder);
    final picture = recorder.endRecording();
    final image = await picture.toImage(200, 100);
    picture.dispose();
    final png = (await image.toByteData(format: ui.ImageByteFormat.png))!;
    image.dispose();
    // Padding dopo IEND: il decoder legge il PNG senza usare i byte aggiuntivi.
    final bytes = Uint8List(2 * 1024 * 1024);
    bytes.setAll(0, png.buffer.asUint8List());
    final decoded = await decodeIconSource(bytes);
    expect(decoded.width, 200);
    expect(decoded.height, 100);
    decoded.dispose();
  });
  test(
    'JPEG EXIF 6: decodifica orientata 40×80 con rosso sopra e blu sotto',
    () async {
      final image = await decodeIconSource(base64Decode(_orientedJpeg));
      try {
        expect(image.width, 40);
        expect(image.height, 80);
        final pixels = (await image.toByteData())!;
        expect(pixels.getUint8((10 * 40 + 20) * 4), greaterThan(200));
        expect(pixels.getUint8((70 * 40 + 20) * 4 + 2), greaterThan(200));
      } finally {
        image.dispose();
      }
    },
  );
}

// JPEG sintetico 80×40, metà rossa e metà blu, tag EXIF Orientation=6.
const _orientedJpeg =
    '/9j/4QAiRXhpZgAASUkqAAgAAAABABIBAwABAAAABgAAAAAAAAD/4AAQSkZJRgABAQAASABIAAD/4QBMRXhpZgAATU0AKgAAAAgAAYdpAAQAAAABAAAAGgAAAAAAA6ABAAMAAAABAAEAAKACAAQAAAABAAAAUKADAAQAAAABAAAAKAAAAAD/7QA4UGhvdG9zaG9wIDMuMAA4QklNBAQAAAAAAAA4QklNBCUAAAAAABDUHYzZjwCyBOmACZjs+EJ+/8AAEQgAKABQAwEiAAIRAQMRAf/EAB8AAAEFAQEBAQEBAAAAAAAAAAABAgMEBQYHCAkKC//EALUQAAIBAwMCBAMFBQQEAAABfQECAwAEEQUSITFBBhNRYQcicRQygZGhCCNCscEVUtHwJDNicoIJChYXGBkaJSYnKCkqNDU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3eHl6g4SFhoeIiYqSk5SVlpeYmZqio6Slpqeoqaqys7S1tre4ubrCw8TFxsfIycrS09TV1tfY2drh4uPk5ebn6Onq8fLz9PX29/j5+v/EAB8BAAMBAQEBAQEBAQEAAAAAAAABAgMEBQYHCAkKC//EALURAAIBAgQEAwQHBQQEAAECdwABAgMRBAUhMQYSQVEHYXETIjKBCBRCkaGxwQkjM1LwFWJy0QoWJDThJfEXGBkaJicoKSo1Njc4OTpDREVGR0hJSlNUVVZXWFlaY2RlZmdoaWpzdHV2d3h5eoKDhIWGh4iJipKTlJWWl5iZmqKjpKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uLj5OXm5+jp6vLz9PX29/j5+v/bAEMAAgICAgICAwICAwUDAwMFBgUFBQUGCAYGBgYGCAoICAgICAgKCgoKCgoKCgwMDAwMDA4ODg4ODw8PDw8PDw8PD//bAEMBAgICBAQEBwQEBxALCQsQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBAQEP/dAAQABf/aAAwDAQACEQMRAD8A+L6KKK/lM/38CiiigAr5Dr68r5Dr/VT9mX/zP/8AuW/92D/Nf9oZ/wAyT/uY/wDcAUUUV/qof5rhRRRQB//Q+L6KKK/lM/38CiiigAr5Dr68r5Dr/VT9mX/zP/8AuW/92D/Nf9oZ/wAyT/uY/wDcAUUUV/qof5rhRRRQB//R+L6KKK/lM/38CiiigAr5Dr68r5Dr/VT9mX/zP/8AuW/92D/Nf9oZ/wAyT/uY/wDcAUUUV/qof5rhRRRQB//Z';
