import 'package:flutter/material.dart';

import '../models/general_enums.dart';
import '../themes.dart';
import '../utils/extensions/build_context.dart';
import '../utils/images/android_constants.dart' as constants;
import '../utils/images/generator.dart' as generator;
import 'android/android_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final ValueNotifier<TargetPlatformType> platformNotifier;
  late final ValueNotifier<TargetAssetType> assetTypeNotifier;

  late final TextEditingController legacyIcon;
  late final TextEditingController legacyRoundIcon;
  late final TextEditingController aIconBg;
  late final TextEditingController aIconFg;
  late final TextEditingController aIconFgMono;
  late final ValueNotifier<int> insetPercentage;

  late final TextEditingController splashImg;
  late final TextEditingController splashImgDark;
  late final TextEditingController splashBgImg;
  late final TextEditingController splashBgImgDark;
  late final ValueNotifier<Color> splashColor;
  late final ValueNotifier<Color> splashColorDark;
  late final TextEditingController splashBrand;
  late final TextEditingController splashBrandDark;
  late final ValueNotifier<bool> splashFullscreen;

  @override
  void initState() {
    super.initState();
    platformNotifier = ValueNotifier<TargetPlatformType>(
      TargetPlatformType.android,
    );
    assetTypeNotifier = ValueNotifier<TargetAssetType>(
      TargetAssetType.icons,
    );

    legacyIcon = TextEditingController();
    legacyRoundIcon = TextEditingController();
    aIconBg = TextEditingController();
    aIconFg = TextEditingController();
    aIconFgMono = TextEditingController();
    insetPercentage = ValueNotifier<int>(
      constants.defaultAdaptiveIconForegroundInset,
    );

    splashImg = TextEditingController();
    splashImgDark = TextEditingController();
    splashBgImg = TextEditingController();
    splashBgImgDark = TextEditingController();
    splashColor = ValueNotifier<Color>(Colors.white);
    splashColorDark = ValueNotifier<Color>(Colors.black);
    splashBrand = TextEditingController();
    splashBrandDark = TextEditingController();
    splashFullscreen = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    platformNotifier.dispose();
    assetTypeNotifier.dispose();

    legacyIcon.dispose();
    legacyRoundIcon.dispose();
    aIconBg.dispose();
    aIconFg.dispose();
    aIconFgMono.dispose();
    insetPercentage.dispose();

    splashImg.dispose();
    splashImgDark.dispose();
    splashBgImg.dispose();
    splashBgImgDark.dispose();
    splashColor.dispose();
    splashColorDark.dispose();
    splashBrand.dispose();
    splashBrandDark.dispose();
    splashFullscreen.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _titleBar(),
      ),
      body: ValueListenableBuilder(
        valueListenable: platformNotifier,
        builder: (_, TargetPlatformType platform, _) {
          return IndexedStack(
            index: platform.index,
            children: [
              AndroidScreen(
                assetTypeNotifier,
                legacyIcon: legacyIcon,
                legacyRoundIcon: legacyRoundIcon,
                aIconBg: aIconBg,
                aIconFg: aIconFg,
                aIconFgMono: aIconFgMono,
                insetPercentage: insetPercentage,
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

  Widget _titleBar() {
    final loc = context.appLocalizations;
    return Row(
      spacing: AppTheme.defaultSpace,
      children: [
        ValueListenableBuilder(
          valueListenable: platformNotifier,
          builder: (_, TargetPlatformType type, _) {
            return SegmentedButton<TargetPlatformType>(
              segments: TargetPlatformType.values.map(
                (tpt) {
                  final label = switch (tpt) {
                    TargetPlatformType.android => loc.android,
                  };
                  return ButtonSegment(
                    value: tpt,
                    label: Text(label),
                  );
                },
              ).toList(),
              selected: {type},
              onSelectionChanged: (selected) =>
                  platformNotifier.value = selected.single,
            );
          },
        ),
        ValueListenableBuilder(
          valueListenable: assetTypeNotifier,
          builder: (_, TargetAssetType type, _) {
            return SegmentedButton<TargetAssetType>(
              segments: TargetAssetType.values.map(
                (tat) {
                  final label = switch (tat) {
                    TargetAssetType.icons => loc.launcherIcons,
                    TargetAssetType.splash => loc.splashScreen,
                  };
                  return ButtonSegment(
                    value: tat,
                    label: Text(label),
                  );
                },
              ).toList(),
              selected: {type},
              onSelectionChanged: (selected) =>
                  assetTypeNotifier.value = selected.single,
            );
          },
        ),
        const Spacer(),
        OutlinedButton.icon(
          icon: const Icon(Icons.save_rounded),
          label: Text(loc.generateFiles),
          onPressed: _saveFiles,
        ),
        // IconButton(
        //   icon: const Icon(Icons.delete_outline_rounded),
        //   onPressed: () {},
        // ),
      ],
    );
  }

  Future<void> _saveFiles() {
    if (platformNotifier.value == TargetPlatformType.android) {
      return switch (assetTypeNotifier.value) {
        TargetAssetType.icons => generator.saveAndroidIcons(
          context,
          legacyIconPath: legacyIcon.text.trim(),
          legacyRoundIconPath: legacyRoundIcon.text.trim(),
          aIconBgPath: aIconBg.text.trim(),
          aIconFgPath: aIconFg.text.trim(),
          aIconFgmPath: aIconFgMono.text.trim(),
          aIconInsetPercentage: insetPercentage.value,
        ),
        TargetAssetType.splash => generator.saveAndroidSplash(
          context,
          fullscreen: splashFullscreen.value,
          imagePath: splashImg.text.trim(),
          darkImagePath: splashImgDark.text.trim(),
          android12ImagePath: splashImg.text.trim(),
          android12DarkImagePath: splashImgDark.text.trim(),
          android12IconBackgroundColor: null,
          darkAndroid12IconBackgroundColor: null,
          gravity: 'center',
          color: splashColor.value,
          darkColor: splashColorDark.value,
          android12BackgroundColor: splashColor.value,
          android12DarkBackgroundColor: splashColorDark.value,
          backgroundImage: splashBgImg.text.trim(),
          darkBackgroundImage: splashBgImgDark.text.trim(),
          brandingImagePath: splashBrand.text.trim(),
          brandingDarkImagePath: splashBrandDark.text.trim(),
          android12BrandingImagePath: splashBrand.text.trim(),
          android12DarkBrandingImagePath: splashBrandDark.text.trim(),
          brandingBottomPadding: null,
          brandingGravity: 'bottom',
        ),
      };
    }
    return Future.value();
  }
}
