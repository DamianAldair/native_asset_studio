import 'package:flutter/material.dart';
import 'package:multi_value_listenable_builder/multi_value_listenable_builder.dart';

import '../../themes.dart';
import '../../utils/extensions/build_context.dart';
import '../../utils/file_chooser.dart' as file_chooser;
import '../../utils/text_field.dart';
import '../../widgets/list_tiles.dart';
import '../../widgets/splash.dart';

class SplashScreen extends StatefulWidget {
  final TextEditingController splashImg;
  final TextEditingController splashImgDark;
  final TextEditingController splashBgImg;
  final TextEditingController splashBgImgDark;
  final ValueNotifier<Color> splashColor;
  final ValueNotifier<Color> splashColorDark;
  final TextEditingController splashBrand;
  final TextEditingController splashBrandDark;
  final ValueNotifier<bool> splashFullscreen;

  const SplashScreen({
    super.key,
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
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final ValueNotifier<bool> safeZone;
  late final ValueNotifier<bool> darkMode;

  @override
  void initState() {
    super.initState();
    safeZone = ValueNotifier<bool>(true);
    darkMode = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    safeZone.dispose();
    darkMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.appLocalizations;
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const .all(AppTheme.defaultSpace),
                child: Column(
                  spacing: AppTheme.defaultSpace,
                  children: [
                    TextFormField(
                      controller: widget.splashImg,
                      readOnly: true,
                      decoration: TextFieldUtil.basicInputDecoration(
                        loc.image,
                        suffixIconBuilder: () => file_chooser.pickerButton(
                          () => file_chooser.selectFile(
                            controller: widget.splashImg,
                            dialogTitle: loc.selectX(loc.image),
                          ),
                          () => file_chooser.removePath(widget.splashImg),
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: widget.splashImgDark,
                      readOnly: true,
                      decoration: TextFieldUtil.basicInputDecoration(
                        loc.imageDark,
                        suffixIconBuilder: () => file_chooser.pickerButton(
                          () => file_chooser.selectFile(
                            controller: widget.splashImgDark,
                            dialogTitle: loc.selectX(loc.imageDark),
                          ),
                          () => file_chooser.removePath(widget.splashImgDark),
                        ),
                      ),
                    ),
                    // TextFormField(
                    //   controller: widget.splashBgImg,
                    //   readOnly: true,
                    //   decoration: TextFieldUtil.basicInputDecoration(
                    //     loc.background,
                    //     suffixIconBuilder: () => file_chooser.pickerButton(
                    //       () => file_chooser.selectFile(
                    //         controller: widget.splashBgImg,
                    //         dialogTitle: loc.selectX(loc.background),
                    //       ),
                    //       () => file_chooser.removePath(widget.splashBgImg),
                    //     ),
                    //   ),
                    // ),
                    // TextFormField(
                    //   controller: widget.splashBgImgDark,
                    //   readOnly: true,
                    //   decoration: TextFieldUtil.basicInputDecoration(
                    //     loc.backgroundDark,
                    //     suffixIconBuilder: () => file_chooser.pickerButton(
                    //       () => file_chooser.selectFile(
                    //         controller: widget.splashBgImgDark,
                    //         dialogTitle: loc.selectX(loc.backgroundDark),
                    //       ),
                    //       () => file_chooser.removePath(widget.splashBgImgDark),
                    //     ),
                    //   ),
                    // ),
                    ColorPickerListTile(
                      controller: widget.splashColor,
                      title: loc.color,
                    ),
                    ColorPickerListTile(
                      controller: widget.splashColorDark,
                      title: loc.colorDark,
                    ),
                    TextFormField(
                      controller: widget.splashBrand,
                      readOnly: true,
                      decoration: TextFieldUtil.basicInputDecoration(
                        loc.brand,
                        suffixIconBuilder: () => file_chooser.pickerButton(
                          () => file_chooser.selectFile(
                            controller: widget.splashBrand,
                            dialogTitle: loc.selectX(loc.brand),
                          ),
                          () => file_chooser.removePath(widget.splashBrand),
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: widget.splashBrandDark,
                      readOnly: true,
                      decoration: TextFieldUtil.basicInputDecoration(
                        loc.brandDark,
                        suffixIconBuilder: () => file_chooser.pickerButton(
                          () => file_chooser.selectFile(
                            controller: widget.splashBrandDark,
                            dialogTitle: loc.selectX(loc.brandDark),
                          ),
                          () => file_chooser.removePath(widget.splashBrandDark),
                        ),
                      ),
                    ),
                    ValueListenableBuilder(
                      valueListenable: widget.splashFullscreen,
                      builder: (_, bool value, _) {
                        return CheckboxListTile(
                          controlAffinity: ListTileControlAffinity.leading,
                          value: value,
                          title: Text(loc.fullScreen),
                          onChanged: (bool? newValue) {
                            if (newValue == null) return;
                            widget.splashFullscreen.value = newValue;
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: Column(
              spacing: AppTheme.defaultSpace,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ValueListenableBuilder(
                        valueListenable: safeZone,
                        builder: (_, bool value, _) {
                          return CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.leading,
                            value: value,
                            title: Text(loc.showSafeZone),
                            onChanged: (bool? newValue) {
                              if (newValue == null) return;
                              safeZone.value = newValue;
                            },
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: ValueListenableBuilder(
                        valueListenable: darkMode,
                        builder: (_, bool value, _) {
                          return CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.leading,
                            value: value,
                            title: Text(loc.darkMode),
                            onChanged: (bool? newValue) {
                              if (newValue == null) return;
                              darkMode.value = newValue;
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
                MultiValueListenableBuilder(
                  valueListenables: [
                    safeZone,
                    darkMode,
                    widget.splashFullscreen,
                    widget.splashImg,
                    widget.splashImgDark,
                    widget.splashBgImg,
                    widget.splashBgImgDark,
                    widget.splashColor,
                    widget.splashColorDark,
                    widget.splashBrand,
                    widget.splashBrandDark,
                  ],
                  builder: (_, values, _) {
                    final showSafeZone = values[0] as bool;
                    final isDarkMode = values[1] as bool;
                    final fullscreen = values[2] as bool;
                    final img = values[3] as TextEditingValue;
                    final imgDark = values[4] as TextEditingValue;
                    final imgBg = values[5] as TextEditingValue;
                    final imgBgDark = values[6] as TextEditingValue;
                    final colorBg = values[7] as Color?;
                    final colorBgDark = values[8] as Color?;
                    final brand = values[9] as TextEditingValue;
                    final brandDark = values[10] as TextEditingValue;

                    return SplashPreview(
                      showSafeZone: showSafeZone,
                      darkMode: isDarkMode,
                      fullScreen: fullscreen,
                      img: img.text.trim(),
                      imgDark: imgDark.text.trim(),
                      imgBg: imgBg.text.trim(),
                      imgBgDark: imgBgDark.text.trim(),
                      colorBg: colorBg,
                      colorBgDark: colorBgDark,
                      brand: brand.text.trim(),
                      brandDark: brandDark.text.trim(),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
