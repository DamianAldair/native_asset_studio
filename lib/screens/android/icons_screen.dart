import 'package:flutter/material.dart';
import 'package:multi_value_listenable_builder/multi_value_listenable_builder.dart';

import '../../themes.dart';
import '../../utils/extensions/build_context.dart';
import '../../utils/file_chooser.dart' as file_chooser;
import '../../utils/text_field.dart';
import '../../widgets/icons.dart';

class IconsScreen extends StatefulWidget {
  final TextEditingController legacyIcon;
  final TextEditingController aIconBg;
  final TextEditingController aIconFg;
  final TextEditingController aIconFgMono;

  const IconsScreen({
    super.key,
    required this.legacyIcon,
    required this.aIconBg,
    required this.aIconFg,
    required this.aIconFgMono,
  });

  @override
  State<IconsScreen> createState() => _IconsScreenState();
}

class _IconsScreenState extends State<IconsScreen> {
  late final ValueNotifier<bool> googlePlay;
  late final ValueNotifier<bool> safeZone;
  late final ValueNotifier<bool> safeZoneWhite;
  late final ValueNotifier<bool> monochrome;

  @override
  void initState() {
    super.initState();
    googlePlay = ValueNotifier<bool>(false);
    safeZone = ValueNotifier<bool>(true);
    safeZoneWhite = ValueNotifier<bool>(false);
    monochrome = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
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
        children: [
          Expanded(
            child: Padding(
              padding: const .all(AppTheme.defaultSpace),
              child: Column(
                spacing: AppTheme.defaultSpace,
                children: [
                  TextFormField(
                    controller: widget.legacyIcon,
                    readOnly: true,
                    decoration: TextFieldUtil.basicInputDecoration(
                      loc.legacyIcon,
                      suffixIconBuilder: () => file_chooser.pickerButton(
                        () => file_chooser.selectFile(
                          controller: widget.legacyIcon,
                          dialogTitle: loc.selectX(loc.legacyIcon),
                        ),
                        () => file_chooser.removePath(widget.legacyIcon),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: widget.aIconBg,
                    readOnly: true,
                    decoration: TextFieldUtil.basicInputDecoration(
                      loc.adaptiveIconBackground,
                      suffixIconBuilder: () => file_chooser.pickerButton(
                        () => file_chooser.selectFile(
                          controller: widget.aIconBg,
                          dialogTitle: loc.selectX(loc.adaptiveIconBackground),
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
                          dialogTitle: loc.selectX(loc.adaptiveIconForeground),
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
                      widget.aIconBg,
                      widget.aIconFg,
                      widget.aIconFgMono,
                      googlePlay,
                      monochrome,
                    ],
                    builder: (_, List<dynamic> values, _) {
                      final safeZoneValue = values[0] as bool;
                      final whiteSafeZoneValue = values[1] as bool;
                      final legacyIconValue = values[2] as TextEditingValue;
                      final legacyIconPath = legacyIconValue.text;
                      final aIconBgValue = values[3] as TextEditingValue;
                      final aIconBgPath = aIconBgValue.text;
                      final aIconFgValue = values[4] as TextEditingValue;
                      final aIconFgPath = aIconFgValue.text;
                      final aIconFgMonoValue = values[5] as TextEditingValue;
                      final aIconFgMonoPath = aIconFgMonoValue.text;
                      // final googlePlayValue = values[6] as bool;
                      final monochromeValue = values[7] as bool;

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
                            if (showAdaptive) ...[
                              IconPreview.circle(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.squircle(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.roundedSquare(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.square(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.full(
                                showSafeZone: safeZoneValue,
                                whiteSafeZone: whiteSafeZoneValue,
                                monochrome: monochromeValue,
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
}
