import 'dart:io';

import 'package:image/image.dart';
import 'package:path/path.dart' as path;

import 'android_constants.dart' as constants;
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
    _fullPath(
      initialPath,
      '${constants.androidResFolder}${template.directoryName}/$iconFilePath',
    ),
  ).create(recursive: true);
  await pngFile.writeAsBytes(encodePng(newFile));
}

Future<Image?> _decodeImageFile(String filePath) async =>
    decodeImage(await File(filePath).readAsBytes());

String _fullPath(String initialPath, String relativePath) {
  final separator = RegExp(r'[/\\]');
  final initial = initialPath.replaceAll(separator, path.separator);
  final relative = relativePath.replaceAll(separator, path.separator);
  return path.joinAll([
    ...initial.split(path.separator),
    ...relative.split(path.separator),
  ]);
}

Future<void> createDefaultIcons(String initialPath, String filePath) async {
  final image = await _decodeImageFile(filePath);
  if (image == null) return;

  final concurrentIconUpdates = <Future<void>>[];

  for (final template in constants.androidIcons) {
    concurrentIconUpdates.add(
      _saveNewImage(
        template,
        image,
        initialPath,
        constants.androidFileName,
      ),
    );
  }

  await Future.wait(concurrentIconUpdates);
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
}) async {
  final xmlContent = StringBuffer();

  if (hasBackgroundFile) {
    xmlContent.writeln(
      '  <background android:drawable="@drawable/ic_launcher_background"/>',
    );
  } else {
    xmlContent.writeln(
      '  <background android:drawable="@color/ic_launcher_background"/>',
    );
  }
  xmlContent.write('''
  <foreground>
      <inset
          android:drawable="@drawable/ic_launcher_foreground"
          android:inset="${constants.adaptiveIconForegroundInset}%" />
  </foreground>
''');

  if (hasAndroidAdaptiveMonochrome) {
    xmlContent.write('''
  <monochrome>
      <inset
          android:drawable="@drawable/ic_launcher_monochrome"
          android:inset="${constants.adaptiveIconForegroundInset}%" />
  </monochrome>
''');
  }

  final mipmapXmlFile = File(
    _fullPath(
      initialPath,
      '${constants.androidAdaptiveXmlFolder}${constants.androidDefaultIconName}.xml',
    ),
  );
  await mipmapXmlFile.create(recursive: true);
  await mipmapXmlFile.writeAsString(
    xml_template.mipmapXmlFile(xmlContent.toString()),
  );
}
