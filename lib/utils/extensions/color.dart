// Source - https://stackoverflow.com/a
// Posted by Natesh bhat
// Retrieved 2025-11-18, License - CC BY-SA 4.0

import 'dart:ui';

import 'package:image/image.dart' as image;

extension HexColor on Color {
  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  String toHex({bool leadingHashSign = true}) =>
      '${leadingHashSign ? '#' : ''}'
      '${_channelToInt(r).toRadixString(16).padLeft(2, '0')}'
      '${_channelToInt(g).toRadixString(16).padLeft(2, '0')}'
      '${_channelToInt(b).toRadixString(16).padLeft(2, '0')}';

  image.Color toImageColor() =>
      image.ColorRgb8(r.toInt(), g.toInt(), b.toInt());

  int _channelToInt(num channel) => (channel * 255.0).round().clamp(0, 255);
}
