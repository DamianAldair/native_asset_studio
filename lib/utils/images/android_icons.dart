import 'dart:io';

import 'package:image/image.dart';

import 'android_constants.dart' as constants;
import 'utils.dart' as utils;
import 'xml_templates.dart' as xml_template;

Image _createResizedImage(int iconSize, Image image) {
  final interpolation = image.width >= iconSize
      ? Interpolation.average
      : Interpolation.linear;
  return copyResize(
    image,
    width: iconSize,
    height: iconSize,
    interpolation: interpolation,
  );
}

Future<void> _saveNewImage(
  constants.AndroidIconTemplate template,
  Image image,
  String initialPath,
  String iconFilePath,
) async {
  final Image newFile = _createResizedImage(template.size, image);
  final pngFile = await File(
    utils.fullPath(
      initialPath,
      '${constants.androidResFolder}${template.directoryName}/$iconFilePath',
    ),
  ).create(recursive: true);
  await pngFile.writeAsBytes(encodePng(newFile));
}

Future<Image?> _decodeImageFile(String filePath) async =>
    decodeImage(await File(filePath).readAsBytes());

Future<void> createDefaultIcons(
  String initialPath,
  String defaultFilePath, [
  String? roundFilePath,
]) async {
  final defaultImage = await _decodeImageFile(defaultFilePath);
  if (defaultImage == null) return;

  final concurrentIconUpdates = <Future<void>>[];

  for (final template in constants.androidIcons) {
    concurrentIconUpdates.add(
      _saveNewImage(
        template,
        defaultImage,
        initialPath,
        constants.androidDefaultFileName,
      ),
    );
  }

  await Future.wait(concurrentIconUpdates);

  if (roundFilePath == null) return;
  final roundImage = await _decodeImageFile(roundFilePath);
  if (roundImage == null) return;

  for (final template in constants.androidIcons) {
    concurrentIconUpdates.add(
      _saveNewImage(
        template,
        roundImage,
        initialPath,
        constants.androidRoundFileName,
      ),
    );
  }
}

Future<void> createAdaptiveBackgrounds(
  String initialPath, {
  String? adaptiveIconBackgroundImagePath,
  Color? adaptiveIconBackgroundColor,
}) async {
  assert(
    adaptiveIconBackgroundImagePath == null ||
        adaptiveIconBackgroundColor == null,
  );

  final concurrentImageUpdates = <Future<void>>[];

  if (adaptiveIconBackgroundImagePath != null) {
    final image = await _decodeImageFile(adaptiveIconBackgroundImagePath);
    if (image == null) return;

    for (final androidIcon in constants.adaptiveForegroundIcons) {
      concurrentImageUpdates.add(
        _saveNewImage(
          androidIcon,
          image,
          initialPath,
          constants.androidAdaptiveBackgroundFileName,
        ),
      );
    }
  } else {
    // await updateColorsXmlFile(backgroundConfig, flavor);
  }

  await Future.wait(concurrentImageUpdates);
}

Future<void> createAdaptiveIcons(
  String initialPath,
  String foregroundImagePath,
) async {
  final foregroundImage = await _decodeImageFile(foregroundImagePath);
  if (foregroundImage == null) return;

  final concurrentImageUpdates = <Future<void>>[];

  for (final androidIcon in constants.adaptiveForegroundIcons) {
    concurrentImageUpdates.add(
      _saveNewImage(
        androidIcon,
        foregroundImage,
        initialPath,
        constants.androidAdaptiveForegroundFileName,
      ),
    );
  }

  await Future.wait(concurrentImageUpdates);
}

Future<void> createAdaptiveMonochromeIcons(
  String initialPath,
  String monochromeImagePath,
) async {
  final monochromeImage = await decodeImageFile(monochromeImagePath);
  if (monochromeImage == null) return;

  final concurrentIconUpdates = <Future<void>>[];
  for (final androidIcon in constants.adaptiveForegroundIcons) {
    concurrentIconUpdates.add(
      _saveNewImage(
        androidIcon,
        monochromeImage,
        initialPath,
        constants.androidAdaptiveMonochromeFileName,
      ),
    );
  }
  await Future.wait(concurrentIconUpdates);
}

Future<void> createMipmapXmlFile({
  required String initialPath,
  required bool hasBackgroundFile,
  required bool hasAndroidAdaptive,
  required bool hasAndroidAdaptiveMonochrome,
  required int insetPercentage,
}) async {
  assert(insetPercentage >= 0 && insetPercentage <= 100);

  final xmlContent = StringBuffer();

  if (hasBackgroundFile) {
    xmlContent.writeln(
      '  <background android:drawable="@drawable/${constants.androidAdaptiveBackgroundName}"/>',
    );
  } else {
    xmlContent.writeln(
      '  <background android:drawable="@color/${constants.androidAdaptiveBackgroundName}"/>',
    );
  }
  if (insetPercentage == 0) {
    xmlContent.write('''
  <foreground android:drawable="@drawable/${constants.androidAdaptiveForegroundName}"/>
''');
  } else {
    xmlContent.write('''
  <foreground>
      <inset
          android:drawable="@drawable/${constants.androidAdaptiveForegroundName}"
          android:inset="$insetPercentage%" />
  </foreground>
''');
  }

  if (hasAndroidAdaptiveMonochrome) {
    if (insetPercentage == 0) {
      xmlContent.write('''
  <monochrome android:drawable="@drawable/${constants.androidAdaptiveMonochromeName}"/>
''');
    } else {
      xmlContent.write('''
  <monochrome>
      <inset
          android:drawable="@drawable/${constants.androidAdaptiveMonochromeName}"
          android:inset="$insetPercentage%" />
  </monochrome>
''');
    }
  }

  final mipmapXmlFile = File(
    utils.fullPath(
      initialPath,
      '${constants.androidAdaptiveXmlFolder}${constants.androidDefaultIconName}.xml',
    ),
  );
  await mipmapXmlFile.create(recursive: true);
  await mipmapXmlFile.writeAsString(
    xml_template.mipmapXmlFile(xmlContent.toString()),
  );
}
