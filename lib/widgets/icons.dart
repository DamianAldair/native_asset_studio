import 'dart:io';

import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../themes.dart';

enum IconType {
  googlePlayStore,
  legacy,
  roundLegacy,
  circle,
  squircle,
  roundedSquare,
  square,
  full
  ;

  String localizedName(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return switch (this) {
      .googlePlayStore => loc.googlePlayStore,
      .legacy => loc.legacy,
      .roundLegacy => loc.roundLegacy,
      .circle => loc.circle,
      .squircle => loc.squircle,
      .roundedSquare => loc.roundedSquare,
      .square => loc.square,
      .full => loc.fullImage,
    };
  }
}

const reservedSpace = 108;
const maskLimit = 72;
const iconSafeZone = 66;
const idealIconSpaceMax = 52;
const idealIconSpaceMin = 36;

class IconPreview extends StatelessWidget {
  final IconType _type;
  final double inset;
  final bool showSafeZone;
  final bool whiteSafeZone;
  final bool monochrome;
  final String bg;
  final String fg;
  final String fgm;

  const IconPreview.googlePlayStore({
    super.key,
    required this.fg,
    required this.bg,
  }) : _type = IconType.googlePlayStore,
       showSafeZone = false,
       whiteSafeZone = false,
       monochrome = false,
       inset = 0.0,
       fgm = '';

  const IconPreview.legacy({
    super.key,
    required this.fg,
  }) : _type = IconType.legacy,
       showSafeZone = false,
       whiteSafeZone = false,
       monochrome = false,
       inset = 0.0,
       bg = '',
       fgm = '';

  const IconPreview.roundLegacy({
    super.key,
    required this.fg,
  }) : _type = IconType.roundLegacy,
       showSafeZone = false,
       whiteSafeZone = false,
       monochrome = false,
       inset = 0.0,
       bg = '',
       fgm = '';

  const IconPreview.circle({
    super.key,
    required this.showSafeZone,
    required this.whiteSafeZone,
    required this.monochrome,
    required this.inset,
    required this.bg,
    required this.fg,
    required this.fgm,
  }) : _type = IconType.circle;

  const IconPreview.squircle({
    super.key,
    required this.showSafeZone,
    required this.whiteSafeZone,
    required this.monochrome,
    required this.inset,
    required this.bg,
    required this.fg,
    required this.fgm,
  }) : _type = IconType.squircle;

  const IconPreview.roundedSquare({
    super.key,
    required this.showSafeZone,
    required this.whiteSafeZone,
    required this.monochrome,
    required this.inset,
    required this.bg,
    required this.fg,
    required this.fgm,
  }) : _type = IconType.roundedSquare;

  const IconPreview.square({
    super.key,
    required this.showSafeZone,
    required this.whiteSafeZone,
    required this.monochrome,
    required this.inset,
    required this.bg,
    required this.fg,
    required this.fgm,
  }) : _type = IconType.square;

  const IconPreview.full({
    super.key,
    required this.showSafeZone,
    required this.whiteSafeZone,
    required this.monochrome,
    required this.inset,
    required this.bg,
    required this.fg,
    required this.fgm,
  }) : _type = IconType.full;

  @override
  Widget build(BuildContext context) {
    const size = 300.0;
    final fgScale = 1 - (inset * 2 / 100);

    final children = <Widget>[];

    final fBg = File(bg);
    final fFg = File(fg);
    final fFgm = File(fgm);

    if (fBg.existsSync()) {
      children.add(Image.file(fBg));
    }
    if (!monochrome) {
      if (fFg.existsSync()) {
        children.add(
          Transform.scale(
            scale: fgScale,
            child: Image.file(fFg),
          ),
        );
      }
    } else {
      if (fFgm.existsSync()) {
        children.add(
          Transform.scale(
            scale: fgScale,
            child: Image.file(fFgm),
          ),
        );
      }
    }
    if (showSafeZone) {
      final decoration = BoxDecoration(
        border: Border.all(
          color: whiteSafeZone ? Colors.white : Colors.black.withAlpha(100),
          width: 1,
        ),
      );
      final circularBorderRadius = BorderRadius.circular(size);
      final roundedBorderRadius = BorderRadius.circular(size * 0.15);
      children.add(
        Stack(
          alignment: .center,
          children: [
            Transform.scale(
              scale: maskLimit / reservedSpace,
              child: Container(decoration: decoration),
            ),
            Transform.scale(
              scale: iconSafeZone / reservedSpace,
              child: Container(
                decoration: decoration.copyWith(
                  borderRadius: circularBorderRadius,
                ),
              ),
            ),
            Transform.scale(
              scale: idealIconSpaceMax / reservedSpace,
              child: Container(
                decoration: decoration.copyWith(
                  borderRadius: circularBorderRadius,
                ),
              ),
            ),
            Transform.scale(
              scale: idealIconSpaceMin / reservedSpace,
              child: Container(
                decoration: decoration.copyWith(
                  borderRadius: circularBorderRadius,
                ),
              ),
            ),
            Transform.scale(
              scale: idealIconSpaceMax / reservedSpace,
              child: Container(
                height: size,
                width: size * idealIconSpaceMin / idealIconSpaceMax,
                decoration: decoration.copyWith(
                  borderRadius: roundedBorderRadius,
                ),
              ),
            ),
            Transform.scale(
              scale: idealIconSpaceMax / reservedSpace,
              child: Container(
                height: size * idealIconSpaceMin / idealIconSpaceMax,
                width: size,
                decoration: decoration.copyWith(
                  borderRadius: roundedBorderRadius,
                ),
              ),
            ),
            Transform.scale(
              scale:
                  (idealIconSpaceMin + idealIconSpaceMax) / 2 / reservedSpace,
              child: Container(
                decoration: decoration.copyWith(
                  borderRadius: roundedBorderRadius,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final scaleFixer =
        [
          IconType.circle,
          IconType.squircle,
          IconType.roundedSquare,
          IconType.square,
        ].contains(_type)
        ? (reservedSpace + iconSafeZone) / reservedSpace
        : 1.0;

    Widget icon = Transform.scale(
      scale: scaleFixer,
      child: Stack(children: children),
    );

    if (_type == IconType.circle) {
      icon = ClipOval(child: icon);
    } else if (_type == IconType.squircle) {
      icon = ClipPath(
        clipper: ShapeBorderClipper(
          shape: ContinuousRectangleBorder(
            borderRadius: BorderRadius.circular(size * 0.7),
          ),
        ),
        child: icon,
      );
    } else if (_type == IconType.roundedSquare) {
      icon = ClipRRect(
        borderRadius: .circular(size / 6),
        child: icon,
      );
    } else if (_type == IconType.square) {
      icon = ClipRRect(child: icon);
    }

    return Padding(
      padding: const .all(AppTheme.defaultSpace),
      child: Column(
        spacing: 5,
        children: [
          SizedBox.square(
            dimension: size,
            child: icon,
          ),
          Text(_type.localizedName(context)),
        ],
      ),
    );
  }
}
