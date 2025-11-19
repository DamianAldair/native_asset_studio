import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class SplashPreview extends StatelessWidget {
  final bool showSafeZone;
  final bool darkMode;
  final bool fullScreen;
  final String img;
  final String? imgDark;
  final String? imgBg;
  final String? imgBgDark;
  final Color? colorBg;
  final Color? colorBgDark;
  final String? brand;
  final String? brandDark;

  const SplashPreview({
    super.key,
    required this.showSafeZone,
    required this.darkMode,
    required this.fullScreen,
    required this.img,
    this.imgDark,
    this.imgBg,
    this.imgBgDark,
    this.colorBg,
    this.colorBgDark,
    this.brand,
    this.brandDark,
  });

  @override
  Widget build(BuildContext context) {
    const screenWidth = 225.0;
    const screenHeight = 400.0;
    const statusBarHeight = 15.0;
    final imgFile = File(img);
    final hasImgFile = imgFile.existsSync();
    final imgDarkFile = File(imgDark ?? '');
    final hasImgDarkFile = imgDarkFile.existsSync();
    final imgBgFile = File(imgBg ?? '');
    final hasImgBgFile = imgBgFile.existsSync();
    final imgBgDarkFile = File(imgBgDark ?? '');
    final hasImgBgDarkFile = imgBgDarkFile.existsSync();
    final brandFile = File(brand ?? '');
    final hasBrandFile = brandFile.existsSync();
    final brandDarkFile = File(brandDark ?? '');
    final hasBrandDarkFile = brandDarkFile.existsSync();

    return Container(
      height: screenHeight,
      width: screenWidth,
      color: !darkMode
          ? (colorBg ?? Colors.white)
          : (colorBgDark ?? Colors.black),
      child: Stack(
        alignment: .center,
        children: [
          if (!fullScreen)
            Positioned(
              top: 0.0,
              child: Container(
                height: statusBarHeight,
                width: screenWidth,
                color: Colors.white.withAlpha(!darkMode ? 100 : 50),
                child: Row(
                  children: [
                    Text(
                      () {
                        final dt = DateTime.now();
                        final min = dt.minute > 9
                            ? dt.minute.toString()
                            : '0${dt.minute}';
                        return '${dt.hour}:$min';
                      }(),
                      style: TextStyle(
                        fontSize: statusBarHeight * 0.8,
                        height: 1,
                        color: darkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.network_cell_rounded,
                      size: statusBarHeight * 0.6,
                      color: darkMode ? Colors.white : Colors.black,
                    ),
                    Padding(
                      padding: const .symmetric(horizontal: 5.0),
                      child: Transform.rotate(
                        angle: -math.pi / 2,
                        child: Icon(
                          Icons.battery_4_bar_rounded,
                          size: statusBarHeight * 1.3,
                          color: darkMode ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ?() {
            final image = darkMode && hasImgBgDarkFile
                ? Image.file(
                    imgBgDarkFile,
                    fit: BoxFit.cover,
                  )
                : hasImgBgFile
                ? Image.file(
                    imgBgFile,
                    fit: BoxFit.cover,
                  )
                : null;
            if (image == null) return null;
            return SizedBox(
              height: screenHeight,
              width: screenWidth,
              child: image,
            );
          }(),

          ?() {
            final image = darkMode && hasImgDarkFile
                ? Image.file(
                    imgDarkFile,
                    fit: BoxFit.cover,
                  )
                : hasImgFile
                ? Image.file(
                    imgFile,
                    fit: BoxFit.cover,
                  )
                : null;
            if (image == null) return null;
            const size = screenWidth * 0.77;
            const innerSize = size * 2 / 3;
            final color = darkMode ? Colors.white : Colors.grey;
            return SizedBox(
              height: size,
              width: size,
              child: Stack(
                alignment: .center,
                children: [
                  image,
                  if (showSafeZone) ...[
                    Container(
                      alignment: .center,
                      height: size,
                      width: size,
                      decoration: BoxDecoration(
                        border: Border.all(color: color, width: 2.0),
                      ),
                    ),
                    Container(
                      alignment: .center,
                      height: innerSize,
                      width: innerSize,
                      decoration: BoxDecoration(
                        borderRadius: .circular(innerSize),
                        border: Border.all(color: color, width: 2.0),
                      ),
                    ),
                  ],
                ],
              ),
            );
          }(),

          ?() {
            final image = darkMode && hasBrandDarkFile
                ? Image.file(brandDarkFile)
                : hasBrandFile
                ? Image.file(brandFile)
                : null;
            if (image == null) return null;
            const width = screenWidth * 0.50;
            final color = darkMode ? Colors.white : Colors.grey;
            return Positioned(
              bottom: 0.0,
              child: SizedBox(
                width: width,
                child: Stack(
                  alignment: .bottomCenter,
                  children: [
                    image,
                    if (showSafeZone)
                      Container(
                        alignment: .center,
                        height: width * 0.4,
                        width: width,
                        decoration: BoxDecoration(
                          border: Border.all(color: color, width: 2.0),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }(),
        ],
      ),
    );
  }
}
