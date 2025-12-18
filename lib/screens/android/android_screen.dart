import 'package:flutter/material.dart';

import '../../models/general_enums.dart';
import 'icons_screen.dart';
import 'splash_screen.dart';

class AndroidScreen extends StatelessWidget {
  final ValueNotifier<TargetAssetType> assetTypeNotifier;

  final TextEditingController legacyIcon;
  final TextEditingController legacyRoundIcon;
  final TextEditingController aIconBg;
  final TextEditingController aIconFg;
  final TextEditingController aIconFgMono;
  final ValueNotifier<int> insetPercentage;

  final TextEditingController splashImg;
  final TextEditingController splashImgDark;
  final TextEditingController splashBgImg;
  final TextEditingController splashBgImgDark;
  final ValueNotifier<Color> splashColor;
  final ValueNotifier<Color> splashColorDark;
  final TextEditingController splashBrand;
  final TextEditingController splashBrandDark;
  final ValueNotifier<bool> splashFullscreen;

  const AndroidScreen(
    this.assetTypeNotifier, {
    super.key,
    required this.legacyIcon,
    required this.legacyRoundIcon,
    required this.aIconBg,
    required this.aIconFg,
    required this.aIconFgMono,
    required this.insetPercentage,
    required this.splashImg,
    required this.splashImgDark,
    required this.splashBgImg,
    required this.splashBgImgDark,
    required this.splashColor,
    required this.splashColorDark,
    required this.splashBrand,
    required this.splashBrandDark,
    required this.splashFullscreen,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: assetTypeNotifier,
        builder: (_, TargetAssetType type, _) {
          return IndexedStack(
            index: type.index,
            children: [
              IconsScreen(
                legacyIcon: legacyIcon,
                legacyRoundIcon: legacyRoundIcon,
                aIconBg: aIconBg,
                aIconFg: aIconFg,
                aIconFgMono: aIconFgMono,
                insetPercentage: insetPercentage,
              ),
              SplashScreen(
                splashImg: splashImg,
                splashImgDark: splashImgDark,
                splashBgImg: splashBgImg,
                splashBgImgDark: splashBgImgDark,
                splashColor: splashColor,
                splashColorDark: splashColorDark,
                splashBrand: splashBrand,
                splashBrandDark: splashBrandDark,
                splashFullscreen: splashFullscreen,
              ),
            ],
          );
        },
      ),
    );
  }
}
