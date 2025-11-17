const String androidResFolder = "android/app/src/main/res/";
const String androidColorsFile = "android/app/src/main/res/values/colors.xml";
const String androidManifestFile = 'android/app/src/main/AndroidManifest.xml';
const String androidGradleFile = 'android/app/build.gradle';
const String androidLocalPropertiesFile = 'android/local.properties';
// const String androidFlutterGradlePath =
//     'packages/flutter_tools/gradle/flutter.gradle';

/// Default min_sdk value for android
/// https://github.com/flutter/flutter/blob/master/packages/flutter_tools/gradle/flutter.gradle#L35-L37
// const int androidDefaultAndroidMinSDK = 21;
const String androidDefaultIconName = 'ic_launcher';
const String androidFileName = 'ic_launcher.png';
const int adaptiveIconForegroundInset = 16;
const String androidAdaptiveForegroundFileName = 'ic_launcher_foreground.png';
const String androidAdaptiveBackgroundFileName = 'ic_launcher_background.png';
const String androidAdaptiveMonochromeFileName = 'ic_launcher_monochrome.png';
const String androidAdaptiveXmlFolder = '${androidResFolder}mipmap-anydpi-v26/';

class AndroidIconTemplate {
  final String directoryName;
  final int size;

  AndroidIconTemplate({
    required this.size,
    required this.directoryName,
  });
}

/// (sizeID, adaptiveForegroundIconSize, legacyIconSize, density)
final _sizes = <(String, int, int, num)>[
  ('mdpi', 108, 48, 1),
  ('hdpi', 162, 72, 1.5),
  ('xhdpi', 216, 96, 2),
  ('xxhdpi', 324, 144, 3),
  ('xxxhdpi', 432, 192, 4),
];
final adaptiveForegroundIcons = _sizes
    .map(
      (s) => AndroidIconTemplate(directoryName: 'drawable-${s.$1}', size: s.$2),
    )
    .toList();
final androidIcons = _sizes
    .map(
      (s) => AndroidIconTemplate(directoryName: 'mipmap-${s.$1}', size: s.$3),
    )
    .toList();
