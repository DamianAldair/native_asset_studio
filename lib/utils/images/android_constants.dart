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
const String androidDefaultFileName = '$androidDefaultIconName.png';
const String androidRoundIconName = 'ic_launcher_round';
const String androidRoundFileName = '$androidRoundIconName.png';
const int defaultAdaptiveIconForegroundInset = 16;
const String androidAdaptiveForegroundName = 'ic_launcher_foreground';
const String androidAdaptiveForegroundFileName =
    '$androidAdaptiveForegroundName.png';
const String androidAdaptiveBackgroundName = 'ic_launcher_background';
const String androidAdaptiveBackgroundFileName =
    '$androidAdaptiveBackgroundName.png';
const String androidAdaptiveMonochromeName = 'ic_launcher_monochrome';
const String androidAdaptiveMonochromeFileName =
    '$androidAdaptiveMonochromeName.png';
const String androidAdaptiveXmlFolder = '${androidResFolder}mipmap-anydpi-v26/';

const int imageWithoutBgSize = 288;
const int imageWithBgSize = 240;
const int brandingHeight = 80;
const int brandingWidth = 200;
const String splashFileName = 'splash.png';
const String splash12FileName = 'android12splash.png';
const String brandingFileName = 'branding.png';
const String branding12FileName = 'android12branding.png';
const String androidDrawableFolder = '${androidResFolder}drawable/';
const String androidNightDrawableFolder = '${androidResFolder}drawable-night/';
const String androidV21DrawableFolder = '${androidResFolder}drawable-v21/';
const String androidNightV21DrawableFolder =
    '${androidResFolder}drawable-night-v21/';
const String androidLaunchBackgroundFile =
    '${androidDrawableFolder}launch_background.xml';
const String androidLaunchDarkBackgroundFile =
    '${androidNightDrawableFolder}launch_background.xml';
const String androidV21LaunchBackgroundFile =
    '${androidV21DrawableFolder}launch_background.xml';
const String androidV21LaunchDarkBackgroundFile =
    '${androidNightV21DrawableFolder}launch_background.xml';
const String androidV31StylesFile = '${androidResFolder}values-v31/styles.xml';
const String androidV31StylesNightFile =
    '${androidResFolder}values-night-v31/styles.xml';
const String androidStylesFile = '${androidResFolder}values/styles.xml';
const String androidNightStylesFile =
    '${androidResFolder}values-night/styles.xml';

class AndroidIconTemplate {
  final String directoryName;
  final int size;

  AndroidIconTemplate({
    required this.size,
    required this.directoryName,
  });
}

class AndroidDrawableTemplate {
  final String directoryName;
  final double pixelDensity;

  AndroidDrawableTemplate({
    required this.directoryName,
    required this.pixelDensity,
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

final imagesTemplates = _generateImageTemplates();
final imageDarkTemplates = _generateImageTemplates(dark: true);
final imagesAndroid12Templates = _generateImageTemplates(android12: true);
final imagesAndroid12DarkTemplates = _generateImageTemplates(
  android12: true,
  dark: true,
);

List<AndroidDrawableTemplate> _generateImageTemplates({
  bool dark = false,
  bool android12 = false,
}) {
  final prefix = "drawable${dark ? '-night' : ''}";
  final suffix = android12 ? '-v31' : '';
  return _sizes
      .map(
        (s) => AndroidDrawableTemplate(
          directoryName: '$prefix-${s.$1}$suffix',
          pixelDensity: s.$4.toDouble(),
        ),
      )
      .toList();
}
