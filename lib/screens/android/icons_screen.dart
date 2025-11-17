import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:multi_value_listenable_builder/multi_value_listenable_builder.dart';

import '../../themes.dart';
import '../../utils/extensions/build_context.dart';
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
  late final ValueNotifier<bool> monochrome;

  @override
  void initState() {
    super.initState();
    googlePlay = ValueNotifier<bool>(false);
    safeZone = ValueNotifier<bool>(true);
    monochrome = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    googlePlay.dispose();
    safeZone.dispose();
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
                      suffixIconBuilder: () => _pickerButton(
                        () => _selectFile(
                          controller: widget.legacyIcon,
                          dialogTitle: loc.selectX(loc.legacyIcon),
                        ),
                        () => _removePath(widget.legacyIcon),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: widget.aIconBg,
                    readOnly: true,
                    decoration: TextFieldUtil.basicInputDecoration(
                      loc.adaptiveIconBackground,
                      suffixIconBuilder: () => _pickerButton(
                        () => _selectFile(
                          controller: widget.aIconBg,
                          dialogTitle: loc.selectX(loc.adaptiveIconBackground),
                        ),
                        () => _removePath(widget.aIconBg),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: widget.aIconFg,
                    readOnly: true,
                    decoration: TextFieldUtil.basicInputDecoration(
                      loc.adaptiveIconForeground,
                      suffixIconBuilder: () => _pickerButton(
                        () => _selectFile(
                          controller: widget.aIconFg,
                          dialogTitle: loc.selectX(loc.adaptiveIconForeground),
                        ),
                        () => _removePath(widget.aIconFg),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: widget.aIconFgMono,
                    readOnly: true,
                    decoration: TextFieldUtil.basicInputDecoration(
                      loc.adaptiveIconForegroundMonochrome,
                      suffixIconBuilder: () => _pickerButton(
                        () => _selectFile(
                          controller: widget.aIconFgMono,
                          dialogTitle: loc.selectX(
                            loc.adaptiveIconForegroundMonochrome,
                          ),
                        ),
                        () => _removePath(widget.aIconFgMono),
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
                      widget.legacyIcon,
                      widget.aIconBg,
                      widget.aIconFg,
                      widget.aIconFgMono,
                      googlePlay,
                      monochrome,
                    ],
                    builder: (_, List<dynamic> values, _) {
                      final safeZoneValue = values[0] as bool;
                      final legacyIconValue = values[1] as TextEditingValue;
                      final legacyIconPath = legacyIconValue.text;
                      final aIconBgValue = values[2] as TextEditingValue;
                      final aIconBgPath = aIconBgValue.text;
                      final aIconFgValue = values[3] as TextEditingValue;
                      final aIconFgPath = aIconFgValue.text;
                      final aIconFgMonoValue = values[4] as TextEditingValue;
                      final aIconFgMonoPath = aIconFgMonoValue.text;
                      // final googlePlayValue = values[5] as bool;
                      final monochromeValue = values[6] as bool;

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
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.squircle(
                                showSafeZone: safeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.roundedSquare(
                                showSafeZone: safeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.square(
                                showSafeZone: safeZoneValue,
                                monochrome: monochromeValue,
                                bg: aIconBgPath,
                                fg: aIconFgPath,
                                fgm: aIconFgMonoPath,
                              ),
                              IconPreview.full(
                                showSafeZone: safeZoneValue,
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

  Widget _pickerButton(
    void Function()? onPressed, [
    void Function()? onSecondaryTap,
  ]) {
    final iconButton = IconButton(
      icon: const Icon(Icons.file_open_outlined),
      onPressed: onPressed,
    );
    if (onSecondaryTap == null) return iconButton;
    return GestureDetector(
      onSecondaryTap: onSecondaryTap,
      child: iconButton,
    );
  }

  Future<void> _selectFile({
    required TextEditingController controller,
    required String dialogTitle,
  }) async {
    final fileResult = await FilePicker.platform.pickFiles(
      dialogTitle: dialogTitle,
      type: FileType.image,
    );
    if (fileResult == null) return;
    controller.text = fileResult.xFiles.single.path;
  }

  void _removePath(TextEditingController controller) => controller.text = '';
}
