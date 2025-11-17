import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../widgets/dialogs.dart';
import '../extensions/build_context.dart';
import 'android_icons.dart' as android_icons;

Future<void> saveAndroidIcons(
  BuildContext context, {
  required String legacyIconPath,
  required String aIconBgPath,
  required String aIconFgPath,
  required String aIconFgmPath,
}) async {
  final canSaveIcons =
      legacyIconPath.trim().isNotEmpty ||
      (aIconBgPath.trim().isNotEmpty && aIconFgPath.trim().isNotEmpty);

  if (!canSaveIcons) {
    showDialog(
      context: context,
      builder: (_) => InfoDialog(context.appLocalizations.noOutputMsg),
    );
    return;
  }

  final selectedDirectory = await FilePicker.platform.getDirectoryPath();
  if (selectedDirectory == null) return;

  final futures = <Future>[];

  if (legacyIconPath.isNotEmpty) {
    futures.add(
      android_icons.createDefaultIcons(selectedDirectory, legacyIconPath),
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
    ),
  );

  await Future.wait(futures);
  if (!context.mounted) return;
  showDialog(
    context: context,
    builder: (_) =>
        SuccessDialog(context.appLocalizations.successfullyOutputMsg),
  );
}

Future<void> saveAndroidSplash() async {}
