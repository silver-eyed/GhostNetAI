import 'dart:io';

import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

/// Converts a user-picked image into a hologram-style bust PNG and returns its
/// saved path (or null on failure).
class HologramImageService {
  static Future<String?> makeHologram(String sourcePath) async {
    try {
      final bytes = await File(sourcePath).readAsBytes();
      var image = img.decodeImage(bytes);
      if (image == null) return null;

      // 1) cover-resize to the hologram frame (896x1200).
      image = _coverResize(image, 896, 1200);

      // 2) simple background removal using the corner color.
      image = _removeBackground(image);

      // 3) save to app documents.
      final dir = await getApplicationDocumentsDirectory();
      final out = '${dir.path}/custom_hologram.png';
      await File(out).writeAsBytes(img.encodePng(image));
      return out;
    } catch (_) {
      return null;
    }
  }

  static img.Image _coverResize(img.Image src, int w, int h) {
    final srcAspect = src.width / src.height;
    final dstAspect = w / h;
    int cropW, cropH;
    if (srcAspect > dstAspect) {
      cropH = src.height;
      cropW = (src.height * dstAspect).round();
    } else {
      cropW = src.width;
      cropH = (src.width / dstAspect).round();
    }
    final cx = (src.width - cropW) ~/ 2;
    final cy = (src.height - cropH) ~/ 2;
    final cropped = img.copyCrop(src, x: cx, y: cy, width: cropW, height: cropH);
    return img.copyResize(cropped,
        width: w, height: h, interpolation: img.Interpolation.average);
  }

  static img.Image _removeBackground(img.Image image) {
    final w = image.width, h = image.height;
    final corners = <List<int>>[
      [0, 0], [w - 1, 0], [0, h - 1], [w - 1, h - 1], [w ~/ 2, 0], [w ~/ 2, h - 1],
    ];
    var r = 0, g = 0, b = 0, n = 0;
    for (final c in corners) {
      final p = image.getPixel(c[0], c[1]);
      r += p.r.toInt();
      g += p.g.toInt();
      b += p.b.toInt();
      n++;
    }
    r ~/= n;
    g ~/= n;
    b ~/= n;
    const t = 55;
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final p = image.getPixel(x, y);
        final dr = (p.r.toInt() - r).abs();
        final dg = (p.g.toInt() - g).abs();
        final db = (p.b.toInt() - b).abs();
        if (dr < t && dg < t && db < t) {
          image.setPixelRgba(x, y, p.r.toInt(), p.g.toInt(), p.b.toInt(), 0);
        }
      }
    }
    return image;
  }
}
