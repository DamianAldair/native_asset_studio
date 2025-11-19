import 'dart:io';
import 'dart:ui';

import 'package:image/image.dart' as image;
import 'package:path/path.dart' as p;
import 'package:xml/xml.dart';

import '../extensions/string.dart';
import 'android_constants.dart' as constants;
import 'utils.dart' as utils;
import 'xml_templates.dart' as xml_templates;
import '../extensions/color.dart';

Future<void> applyImageAndroid({
  required String imagePath,
  required String initialPath,
  required String fileName,
  required int width,
  required int height,
  bool dark = false,
  bool android12 = false,
}) async {
  final templates = _getAssociatedTemplates(android12: android12, dark: dark);

  final img = image.decodeImage(File(imagePath).readAsBytesSync());
  if (img == null) return;

  return _saveImageAndroid(
    templates: templates,
    img: img,
    width: width,
    height: height,
    initialPath: initialPath,
    fileName: fileName,
    androidResFolder: constants.androidResFolder,
  );
}

List<constants.AndroidDrawableTemplate> _getAssociatedTemplates({
  required bool android12,
  required bool dark,
}) {
  if (android12) {
    return dark
        ? constants.imagesAndroid12DarkTemplates
        : constants.imagesAndroid12Templates;
  } else {
    return dark ? constants.imageDarkTemplates : constants.imagesTemplates;
  }
}

Future<void> _saveImageAndroid({
  required List<constants.AndroidDrawableTemplate> templates,
  required image.Image img,
  required int width,
  required int height,
  required String initialPath,
  required fileName,
  required String androidResFolder,
}) async {
  for (final template in templates) {
    final newFile = image.copyResize(
      img,
      width: width * template.pixelDensity ~/ 4,
      height: height * template.pixelDensity ~/ 4,
      interpolation: image.Interpolation.average,
    );
    final file = File(
      utils.fullPath(
        initialPath,
        '$androidResFolder${template.directoryName}/$fileName',
      ),
    );
    await file.create(recursive: true);
    await file.writeAsBytes(image.encodePng(newFile));
  }
}

Future<void> createBackground({
  required Color? color,
  required Color? darkColor,
  required String? backgroundImageSource,
  required String? darkBackgroundImageSource,
  required String initialPath,
  required String backgroundImageDestination,
  required String darkBackgroundImageDestination,
}) async {
  final destination = utils.fullPath(
    initialPath,
    backgroundImageDestination,
  );
  if (color != null) {
    final background = image.Image(width: 1, height: 1);
    background.clear(color.toImageColor());
    final file = File(destination);
    await file.create(recursive: true);
    await file.writeAsBytes(image.encodePng(background));
  } else if (backgroundImageSource != null) {
    _createBackgroundImage(
      imageSource: backgroundImageSource,
      imageDestination: destination,
    );
  } else {
    throw Exception('No color string or background image!');
  }

  final darkDestination = utils.fullPath(
    initialPath,
    darkBackgroundImageDestination,
  );
  if (darkColor != null) {
    final background = image.Image(height: 1, width: 1);
    background.clear(darkColor.toImageColor());
    final file = File(darkDestination);
    file.createSync(recursive: true);
    file.writeAsBytesSync(image.encodePng(background));
  } else if (darkBackgroundImageSource != null) {
    _createBackgroundImage(
      imageSource: darkBackgroundImageSource,
      imageDestination: darkDestination,
    );
  } else {
    final file = File(darkDestination);
    if (await file.exists()) await file.delete();
  }
}

Future<void> _createBackgroundImage({
  required String imageSource,
  required String imageDestination,
}) async {
  await File(imageDestination).create(recursive: true);

  // If source image is not already png, convert it, otherwise just copy it.
  if (p.extension(imageSource).toLowerCase() != '.png') {
    final img = image.decodeImage(await File(imageSource).readAsBytes());
    if (img == null) return;
    final imageFile = File(imageDestination);
    await imageFile.create(recursive: true);
    await imageFile.writeAsBytes(image.encodePng(img));
  } else {
    await File(imageSource).copy(imageDestination);
  }
}

/// Updates launch_background.xml adding splash image path
Future<void> applyLaunchBackgroundXml({
  required String initialPath,
  required String launchBackgroundFilePath,
  required String gravity,
  required bool showImage,
  bool showBranding = false,
  int? brandingBottomPadding,
  String brandingGravity = 'bottom',
}) async {
  String brandingGravityValue = brandingGravity;
  final launchBackgroundFile = File(
    utils.fullPath(initialPath, launchBackgroundFilePath),
  );
  await launchBackgroundFile.create(recursive: true);
  final launchBackgroundDocument = XmlDocument.parse(
    xml_templates.androidLaunchBackgroundXml(),
  );

  final layerList = launchBackgroundDocument.getElement('layer-list');
  final List<XmlNode> items = layerList!.children;

  if (showImage) {
    final splashItem = XmlDocument.parse(
      xml_templates.androidLaunchItemXml(),
    ).rootElement.copy();
    splashItem.getElement('bitmap')?.setAttribute('android:gravity', gravity);
    items.add(splashItem);
  }

  if (showBranding && gravity != brandingGravityValue) {
    //add branding when splash image and branding image are not at the same position
    final androidBrandingItemXml = xml_templates
        .androidBrandingItemXml()
        .replaceAll(
          "{bottom_padding}",
          (brandingBottomPadding ?? 0).toString(),
        );
    final brandingItem = XmlDocument.parse(
      androidBrandingItemXml,
    ).rootElement.copy();
    if (brandingGravityValue == 'bottomRight') {
      brandingGravityValue = 'bottom|right';
    } else if (brandingGravityValue == 'bottomLeft') {
      brandingGravityValue = 'bottom|left';
    } else if (brandingGravityValue != 'bottom') {
      brandingGravityValue = 'bottom';
    }
    brandingItem
        .getElement('bitmap')
        ?.setAttribute('android:gravity', brandingGravityValue);
    items.add(brandingItem);
  }

  launchBackgroundFile.writeAsStringSync(
    '${launchBackgroundDocument.toXmlString(pretty: true, indent: '    ')}\n',
  );
}

Future<void> applyStylesXml({
  required bool fullScreen,
  required String initialPath,
  required String file,
  required String template,
  Color? android12BackgroundColor,
  String? android12ImagePath,
  Color? android12IconBackgroundColor,
  String? android12BrandingImagePath,
}) async {
  final stylesFile = File(utils.fullPath(initialPath, file));
  if (!await stylesFile.exists()) {
    await stylesFile.create(recursive: true);
    await stylesFile.writeAsString(template);
  }

  _updateStylesFile(
    fullScreen: fullScreen,
    stylesFile: stylesFile,
    android12BackgroundColor: android12BackgroundColor,
    android12ImagePath: android12ImagePath,
    android12IconBackgroundColor: android12IconBackgroundColor,
    android12BrandingImagePath: android12BrandingImagePath,
  );
}

Future<void> _updateStylesFile({
  required bool fullScreen,
  required File stylesFile,
  required Color? android12BackgroundColor,
  required String? android12ImagePath,
  required Color? android12IconBackgroundColor,
  required String? android12BrandingImagePath,
}) async {
  final stylesDocument = XmlDocument.parse(stylesFile.readAsStringSync());
  final resources = stylesDocument.getElement('resources');
  final styles = resources?.findElements('style');
  if (styles?.length == 1) return;

  XmlElement launchTheme;
  try {
    launchTheme = styles!.singleWhere(
      (element) => element.attributes.any(
        (attribute) =>
            attribute.name.toString() == 'name' &&
            attribute.value == 'LaunchTheme',
      ),
    );
  } on StateError {
    return;
  }

  _replaceElement(
    launchTheme: launchTheme,
    name: 'android:forceDarkAllowed',
    value: "false",
  );

  _replaceElement(
    launchTheme: launchTheme,
    name: 'android:windowFullscreen',
    value: fullScreen.toString(),
  );

  _replaceElement(
    launchTheme: launchTheme,
    name: 'android:windowDrawsSystemBarBackgrounds',
    value: fullScreen.toString(),
  );

  _replaceElement(
    launchTheme: launchTheme,
    name: 'android:windowLayoutInDisplayCutoutMode',
    value: 'shortEdges',
  );

  // In Android 12, the color must be set directly in the styles.xml
  if (android12BackgroundColor == null) {
    _removeElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenBackground',
    );
  } else {
    _replaceElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenBackground',
      value: android12BackgroundColor.toHex(),
    );
  }

  if (android12BrandingImagePath.isNotEmptyAndNotNull) {
    _removeElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenBrandingImage',
    );
  } else {
    _replaceElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenBrandingImage',
      value: '@drawable/android12branding',
    );
  }

  if (android12ImagePath == null) {
    _removeElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenAnimatedIcon',
    );
  } else {
    _replaceElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenAnimatedIcon',
      value: '@drawable/android12splash',
    );
  }

  if (android12IconBackgroundColor == null) {
    _removeElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenIconBackgroundColor',
    );
  } else {
    _replaceElement(
      launchTheme: launchTheme,
      name: 'android:windowSplashScreenIconBackgroundColor',
      value: android12IconBackgroundColor.toHex(),
    );
  }

  stylesFile.writeAsStringSync(
    '${stylesDocument.toXmlString(pretty: true, indent: '    ')}\n',
  );
}

void _replaceElement({
  required XmlElement launchTheme,
  required String name,
  required String value,
}) {
  launchTheme.children.removeWhere(
    (element) => element.attributes.any(
      (attribute) =>
          attribute.name.toString() == 'name' && attribute.value == name,
    ),
  );

  launchTheme.children.add(
    XmlElement(
      XmlName('item'),
      [XmlAttribute(XmlName('name'), name)],
      [XmlText(value)],
    ),
  );
}

void _removeElement({required XmlElement launchTheme, required String name}) {
  launchTheme.children.removeWhere(
    (element) => element.attributes.any(
      (attribute) =>
          attribute.name.toString() == 'name' && attribute.value == name,
    ),
  );
}
