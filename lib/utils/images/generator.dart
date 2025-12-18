import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../widgets/dialogs.dart';
import '../extensions/build_context.dart';
import '../extensions/string.dart';
import 'android_constants.dart' as constants;
import 'android_icons.dart' as android_icons;
import 'android_splash.dart';
import 'xml_templates.dart' as xml_templates;

Future<void> _showSuccessDialog(BuildContext context) => showDialog(
  context: context,
  builder: (_) => SuccessDialog(context.appLocalizations.successfullyOutputMsg),
);

Future<void> saveAndroidIcons(
  BuildContext context, {
  required String legacyIconPath,
  required String legacyRoundIconPath,
  required String aIconBgPath,
  required String aIconFgPath,
  required String aIconFgmPath,
  required int aIconInsetPercentage,
}) async {
  final canSaveIcons =
      legacyIconPath.trim().isNotEmpty ||
      (aIconBgPath.trim().isNotEmpty && aIconFgPath.trim().isNotEmpty);

  if (!canSaveIcons) {
    showDialog(
      context: context,
      builder: (_) => InfoDialog(context.appLocalizations.noOutputIconsMsg),
    );
    return;
  }

  final selectedDirectory = await FilePicker.platform.getDirectoryPath();
  if (selectedDirectory == null) return;

  final futures = <Future>[];

  if (legacyIconPath.isNotEmpty) {
    final roundPath = legacyRoundIconPath.isNotEmpty
        ? legacyRoundIconPath
        : null;
    futures.add(
      android_icons.createDefaultIcons(
        selectedDirectory,
        legacyIconPath,
        roundPath,
      ),
    );
  }
  if (aIconBgPath.isNotEmpty) {
    futures.add(
      android_icons.createAdaptiveBackgrounds(
        selectedDirectory,
        adaptiveIconBackgroundImagePath: aIconBgPath,
      ),
    );
    if (aIconFgPath.isNotEmpty) {
      futures.add(
        android_icons.createAdaptiveIcons(selectedDirectory, aIconFgPath),
      );
    }
    if (aIconFgmPath.isNotEmpty) {
      futures.add(
        android_icons.createAdaptiveMonochromeIcons(
          selectedDirectory,
          aIconFgmPath,
        ),
      );
    }
  }
  futures.add(
    android_icons.createMipmapXmlFile(
      initialPath: selectedDirectory,
      hasBackgroundFile: aIconBgPath.isNotEmpty,
      hasAndroidAdaptive: aIconFgPath.isNotEmpty,
      hasAndroidAdaptiveMonochrome: aIconFgmPath.isNotEmpty,
      insetPercentage: aIconInsetPercentage,
    ),
  );

  await Future.wait(futures);
  if (!context.mounted) return;
  _showSuccessDialog(context);
}

Future<void> saveAndroidSplash(
  BuildContext context, {
  required bool fullscreen,
  required String imagePath,
  required String? darkImagePath,
  required String? android12ImagePath,
  required String? android12DarkImagePath,
  required Color? android12IconBackgroundColor,
  required Color? darkAndroid12IconBackgroundColor,
  required String gravity,

  required Color? color,
  required Color? darkColor,
  required Color? android12BackgroundColor,
  required Color? android12DarkBackgroundColor,

  required String? backgroundImage,
  required String? darkBackgroundImage,

  required String? brandingImagePath,
  required String? brandingDarkImagePath,
  required String? android12BrandingImagePath,
  required String? android12DarkBrandingImagePath,
  required int? brandingBottomPadding,
  required String brandingGravity,
}) async {
  final canSaveImages = imagePath.trim().isNotEmpty;

  if (!canSaveImages) {
    showDialog(
      context: context,
      builder: (_) => InfoDialog(context.appLocalizations.noOutputSplashMsg),
    );
    return;
  }

  final selectedDirectory = await FilePicker.platform.getDirectoryPath();
  if (selectedDirectory == null) return;

  final futures = <Future>[];

  if (imagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: imagePath,
        initialPath: selectedDirectory,
        fileName: constants.splashFileName,
        height: constants.imageWithoutBgSize,
        width: constants.imageWithoutBgSize,
      ),
    );
  }
  if (darkImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: darkImagePath!,
        initialPath: selectedDirectory,
        fileName: constants.splashFileName,
        height: constants.imageWithoutBgSize,
        width: constants.imageWithoutBgSize,
        dark: true,
      ),
    );
  }
  if (android12ImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: android12ImagePath!,
        initialPath: selectedDirectory,
        fileName: constants.splash12FileName,
        height: constants.imageWithoutBgSize,
        width: constants.imageWithoutBgSize,
      ),
    );
  }
  if (android12DarkImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: android12DarkImagePath!,
        dark: true,
        initialPath: selectedDirectory,
        fileName: constants.splash12FileName,
        height: constants.imageWithoutBgSize,
        width: constants.imageWithoutBgSize,
      ),
    );
  }
  if (brandingImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: brandingImagePath!,
        initialPath: selectedDirectory,
        fileName: constants.brandingFileName,
        height: constants.brandingHeight,
        width: constants.brandingWidth,
      ),
    );
  }
  if (brandingDarkImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: brandingDarkImagePath!,
        dark: true,
        initialPath: selectedDirectory,
        fileName: constants.brandingFileName,
        height: constants.brandingHeight,
        width: constants.brandingWidth,
      ),
    );
  }
  if (android12BrandingImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: android12BrandingImagePath!,
        android12: true,
        initialPath: selectedDirectory,
        fileName: constants.branding12FileName,
        height: constants.brandingHeight,
        width: constants.brandingWidth,
      ),
    );
  }
  if (android12DarkBrandingImagePath.isNotEmptyAndNotNull) {
    futures.add(
      applyImageAndroid(
        imagePath: android12DarkBrandingImagePath!,
        dark: true,
        android12: true,
        initialPath: selectedDirectory,
        fileName: constants.branding12FileName,
        height: constants.brandingHeight,
        width: constants.brandingWidth,
      ),
    );
  }
  futures.add(
    createBackground(
      color: color,
      darkColor: darkColor,
      backgroundImageSource: backgroundImage,
      darkBackgroundImageSource: darkBackgroundImage,
      initialPath: selectedDirectory,
      backgroundImageDestination:
          '${constants.androidDrawableFolder}background.png',
      darkBackgroundImageDestination:
          '${constants.androidNightDrawableFolder}background.png',
    ),
  );
  futures.add(
    createBackground(
      color: color,
      darkColor: darkColor,
      backgroundImageSource: backgroundImage,
      darkBackgroundImageSource: darkBackgroundImage,
      initialPath: selectedDirectory,
      backgroundImageDestination:
          '${constants.androidV21DrawableFolder}background.png',
      darkBackgroundImageDestination:
          '${constants.androidNightV21DrawableFolder}background.png',
    ),
  );

  futures.add(
    applyLaunchBackgroundXml(
      gravity: gravity,
      initialPath: selectedDirectory,
      launchBackgroundFilePath: constants.androidLaunchBackgroundFile,
      showImage: true,
      showBranding: brandingImagePath.isNotEmptyAndNotNull,
      brandingGravity: brandingGravity,
      brandingBottomPadding: brandingBottomPadding,
    ),
  );
  if (darkColor != null || darkBackgroundImage != null) {
    futures.add(
      applyLaunchBackgroundXml(
        gravity: gravity,
        initialPath: selectedDirectory,
        launchBackgroundFilePath: constants.androidLaunchDarkBackgroundFile,
        showImage: true,
        showBranding: brandingImagePath.isNotEmptyAndNotNull,
        brandingGravity: brandingGravity,
        brandingBottomPadding: brandingBottomPadding,
      ),
    );
  }
  futures.add(
    applyLaunchBackgroundXml(
      gravity: gravity,
      initialPath: selectedDirectory,
      launchBackgroundFilePath: constants.androidV21LaunchBackgroundFile,
      showImage: true,
      showBranding: brandingImagePath.isNotEmptyAndNotNull,
      brandingGravity: brandingGravity,
      brandingBottomPadding: brandingBottomPadding,
    ),
  );
  if (darkColor != null || darkBackgroundImage != null) {
    futures.add(
      applyLaunchBackgroundXml(
        gravity: gravity,
        initialPath: selectedDirectory,
        launchBackgroundFilePath: constants.androidV21LaunchDarkBackgroundFile,
        showImage: true,
        showBranding: brandingImagePath.isNotEmptyAndNotNull,
        brandingGravity: brandingGravity,
        brandingBottomPadding: brandingBottomPadding,
      ),
    );
  }

  futures.add(
    applyStylesXml(
      fullScreen: fullscreen,
      initialPath: selectedDirectory,
      file: constants.androidV31StylesFile,
      template: xml_templates.androidV31StylesXml(),
      android12BackgroundColor: android12BackgroundColor,
      android12ImagePath: android12ImagePath,
      android12IconBackgroundColor: android12IconBackgroundColor,
      android12BrandingImagePath: android12BrandingImagePath,
    ),
  );
  futures.add(
    applyStylesXml(
      fullScreen: fullscreen,
      initialPath: selectedDirectory,
      file: constants.androidV31StylesNightFile,
      template: xml_templates.androidV31StylesNightXml(),
      android12BackgroundColor: android12DarkBackgroundColor,
      android12ImagePath: android12DarkImagePath,
      android12IconBackgroundColor: darkAndroid12IconBackgroundColor,
      android12BrandingImagePath: android12DarkBrandingImagePath,
    ),
  );
  futures.add(
    applyStylesXml(
      fullScreen: fullscreen,
      initialPath: selectedDirectory,
      file: constants.androidStylesFile,
      template: xml_templates.androidStylesXml(),
    ),
  );
  futures.add(
    applyStylesXml(
      fullScreen: fullscreen,
      initialPath: selectedDirectory,
      file: constants.androidNightStylesFile,
      template: xml_templates.androidStylesNightXml(),
    ),
  );

  await Future.wait(futures);
  if (!context.mounted) return;
  _showSuccessDialog(context);
}
