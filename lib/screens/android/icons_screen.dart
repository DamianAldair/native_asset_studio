import 'package:flutter/material.dart';
import 'package:multi_value_listenable_builder/multi_value_listenable_builder.dart';

import '../../themes.dart';
import '../../utils/extensions/build_context.dart';
import '../../utils/file_chooser.dart' as file_chooser;
import '../../utils/images/android_constants.dart' as constants;
import '../../utils/text_field.dart';
import '../../widgets/icons.dart';

class IconsScreen extends StatefulWidget {
  final TextEditingController legacyIcon;
  final TextEditingController legacyRoundIcon;
  final TextEditingController aIconBg;
  final TextEditingController aIconFg;
  final TextEditingController aIconFgMono;
  final ValueNotifier<int> insetPercentage;

  const IconsScreen({
    super.key,
    required this.legacyIcon,
    required this.legacyRoundIcon,
    required this.aIconBg,
    required this.aIconFg,
    required this.aIconFgMono,
    required this.insetPercentage,
  });

  @override
  State<IconsScreen> createState() => _IconsScreenState();
}

class _IconsScreenState extends State<IconsScreen> {
  late final ScrollController scrollController;
  late final ValueNotifier<bool> googlePlay;
  late final ValueNotifier<bool> safeZone;
  late final ValueNotifier<bool> safeZoneWhite;
  late final ValueNotifier<bool> monochrome;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    googlePlay = ValueNotifier<bool>(false);
    safeZone = ValueNotifier<bool>(true);
    safeZoneWhite = ValueNotifier<bool>(false);
    monochrome = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    scrollController.dispose();
    googlePlay.dispose();
    safeZone.dispose();
    safeZoneWhite.dispose();
    monochrome.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.appLocalizations;
    return Scaffold(
      body: Row(
        crossAxisAlignment: .start,
        children: [
          Expanded(
            child: Padding(
              padding: const .all(AppTheme.defaultSpace),
              child: Scrollbar(
                controller: scrollController,
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    spacing: AppTheme.defaultSpace,
                    crossAxisAlignment: .stretch,
                    children: [
                      _title(loc.legacyIcons, padding: .zero),
                      TextFormField(
                        controller: widget.legacyIcon,
                        readOnly: true,
                        decoration: TextFieldUtil.basicInputDecoration(
                          loc.icon,
                          helper:
                              'android:icon="@mipmap/${constants.androidDefaultIconName}"',
                          helperSelectable: true,
                          suffixIconBuilder: () => file_chooser.pickerButton(
                            () => file_chooser.selectFile(
                              controller: widget.legacyIcon,
                              dialogTitle: loc.selectX(loc.icon),
                            ),
                            () => file_chooser.removePath(widget.legacyIcon),
                          ),
                        ),
                      ),
                      TextFormField(
                        controller: widget.legacyRoundIcon,
                        readOnly: true,
                        decoration: TextFieldUtil.basicInputDecoration(
                          loc.roundIcon,
                          helper:
                              'android:roundIcon="@mipmap/${constants.androidRoundIconName}"',
                          helperSelectable: true,
                          suffixIconBuilder: () => file_chooser.pickerButton(
                            () => file_chooser.selectFile(
                              controller: widget.legacyRoundIcon,
                              dialogTitle: loc.selectX(loc.roundIcon),
                            ),
                            () =>
                                file_chooser.removePath(widget.legacyRoundIcon),
                          ),
                        ),
                      ),

                      _title(loc.adaptiveIcon),
                      TextFormField(
                        controller: widget.aIconBg,
                        readOnly: true,
                        decoration: TextFieldUtil.basicInputDecoration(
                          loc.adaptiveIconBackground,
                          suffixIconBuilder: () => file_chooser.pickerButton(
                            () => file_chooser.selectFile(
                              controller: widget.aIconBg,
                              dialogTitle: loc.selectX(
                                loc.adaptiveIconBackground,
                              ),
                            ),
                            () => file_chooser.removePath(widget.aIconBg),
                          ),
                        ),
                      ),
                      TextFormField(
                        controller: widget.aIconFg,
                        readOnly: true,
                        decoration: TextFieldUtil.basicInputDecoration(
                          loc.adaptiveIconForeground,
                          suffixIconBuilder: () => file_chooser.pickerButton(
                            () => file_chooser.selectFile(
                              controller: widget.aIconFg,
                              dialogTitle: loc.selectX(
                                loc.adaptiveIconForeground,
                              ),
                            ),
                            () => file_chooser.removePath(widget.aIconFg),
                          ),
                        ),
                      ),
                      TextFormField(
                        controller: widget.aIconFgMono,
                        readOnly: true,
                        decoration: TextFieldUtil.basicInputDecoration(
                          loc.adaptiveIconForegroundMonochrome,
                          suffixIconBuilder: () => file_chooser.pickerButton(
                            () => file_chooser.selectFile(
                              controller: widget.aIconFgMono,
                              dialogTitle: loc.selectX(
                                loc.adaptiveIconForegroundMonochrome,
                              ),
                            ),
                            () => file_chooser.removePath(widget.aIconFgMono),
                          ),
                        ),
                      ),
                      ValueListenableBuilder(
                        valueListenable: widget.insetPercentage,
                        builder: (_, int value, _) {
                          const min = 0.0;
                          const max = 50.0;
                          final currentValue = value.clamp(min, max).toInt();
                          final textStyle = context.textTheme.bodyLarge;
                          return Row(
                            children: [
                              Text(
                                '${loc.inset}:',
                                style: textStyle,
                              ),
                              Expanded(
                                child: Slider(
                                  min: min,
                                  max: max,
                                  divisions: max.toInt(),
                                  value: currentValue.toDouble(),
                                  onChanged: (newValue) =>
                                      widget.insetPercentage.value = newValue
                                          .round(),
                                ),
                              ),
                              SizedBox(
                                width: 50.0,
                                child: Text(
                                  '$currentValue %',
                                  style: textStyle,
                                  textAlign: .end,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      // ValueListenableBuilder(
                      //   valueListenable: googlePlay,
                      //   builder: (_, bool value, _) {
                      //     return CheckboxListTile(
                      //       controlAffinity: ListTileControlAffinity.leading,
                      //       value: value,
                      //       title: Text(loc.googlePlayStoreIcon),
                      //       onChanged: (bool? newValue) {
                      //         if (newValue == null) return;
                      //         googlePlay.value = newValue;
                      //       },
                      //     );
                      //   },
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const VerticalDivider(),
          Expanded(
            child: Column(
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
                      child: MultiValueListenableBuilder(
                        valueListenables: [safeZone, safeZoneWhite],
                        builder: (_, values, _) {
                          return CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.leading,
                            value: values[1] as bool,
                            title: Text(loc.whiteSafeZone),
                            onChanged: !(values[0] as bool)
                                ? null
                                : (bool? newValue) {
                                    if (newValue == null) return;
                                    safeZoneWhite.value = newValue;
                                  },
                          );
                        },
                      ),
                    ),
                    Expanded(
                      child: ValueListenableBuilder(
                        valueListenable: monochrome,
                        builder: (_, bool value, _) {
                          return CheckboxListTile(
                            controlAffinity: ListTileControlAffinity.leading,
                            value: value,
                            title: Text(loc.monochrome),
                            onChanged: (bool? newValue) {
                              if (newValue == null) return;
                              monochrome.value = newValue;
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: MultiValueListenableBuilder(
                    valueListenables: [
                      safeZone,
                      safeZoneWhite,
                      widget.legacyIcon,
                      widget.legacyRoundIcon,
                      widget.aIconBg,
                      widget.aIconFg,
                      widget.aIconFgMono,
                      widget.insetPercentage,
                      monochrome,
                      googlePlay,
                    ],
                    builder: (_, List<dynamic> values, _) {
                      final safeZoneValue = values[0] as bool;
                      final whiteSafeZoneValue = values[1] as bool;
                      final legacyIconValue = values[2] as TextEditingValue;
                      final legacyIconPath = legacyIconValue.text;
                      final legacyRoundIconValue =
                          values[3] as TextEditingValue;
                      final legacyRoundIconPath = legacyRoundIconValue.text;
                      final aIconBgValue = values[4] as TextEditingValue;
                      final aIconBgPath = aIconBgValue.text;
                      final aIconFgValue = values[5] as TextEditingValue;
                      final aIconFgPath = aIconFgValue.text;
                      final aIconFgMonoValue = values[6] as TextEditingValue;
                      final aIconFgMonoPath = aIconFgMonoValue.text;
                      final insetPercentage = values[7] as int;
                      final monochromeValue = values[8] as bool;
                      // final googlePlayValue = values[9] as bool;

                      final showAdaptive =
                          aIconBgPath.trim().isNotEmpty ||
                          (aIconFgPath.trim().isNotEmpty &&
                              aIconFgMonoPath.trim().isNotEmpty);

                      return SingleChildScrollView(
                        child: Wrap(
                          spacing: AppTheme.defaultSpace,
                          children: [
                            if (legacyIconPath.trim().isNotEmpty)
                              IconPreview.legacy(
                                fg: legacyIconPath,
                              ),
                            if (legacyRoundIconPath.trim().isNotEmpty)
                              IconPreview.roundLegacy(
                                fg: legacyRoundIconPath,
                              ),
                            if (showAdaptive) ...[
                              IconPreview.circle(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                inset: insetPercentage.toDouble(),
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.squircle(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                inset: insetPercentage.toDouble(),
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.roundedSquare(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                inset: insetPercentage.toDouble(),
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.square(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                inset: insetPercentage.toDouble(),
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.full(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                inset: insetPercentage.toDouble(),
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                            ],
                            // if (googlePlayValue && showAdaptive)
                            //   IconPreview.googlePlayStore(
                            //     bg: aIconBgPath,
                            //     fg: aIconFgPath,
                            //   ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _title(
    String text, {
    EdgeInsetsGeometry padding = const .only(top: 10.0),
  }) {
    return Padding(
      padding: padding,
      child: Text(
        text,
        style: context.textTheme.titleMedium,
      ),
    );
  }
}
