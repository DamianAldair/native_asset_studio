import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../models/general_enums.dart';
import '../themes.dart';
import '../utils/extensions/build_context.dart';
import '../utils/images/android_icons.dart' as android_icons;
import '../widgets/dialogs.dart';
import 'android/android_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final ValueNotifier<TargetPlatformType> platformNotifier;
  late final ValueNotifier<TargetAssetType> assetTypeNotifier;
  late final TextEditingController legacyIcon;
  late final TextEditingController aIconBg;
  late final TextEditingController aIconFg;
  late final TextEditingController aIconFgMono;

  @override
  void initState() {
    super.initState();
    platformNotifier = ValueNotifier<TargetPlatformType>(
      TargetPlatformType.android,
    );
    assetTypeNotifier = ValueNotifier<TargetAssetType>(
      TargetAssetType.icons,
    );
    legacyIcon = TextEditingController();
    aIconBg = TextEditingController();
    aIconFg = TextEditingController();
    aIconFgMono = TextEditingController();
  }

  @override
  void dispose() {
    platformNotifier.dispose();
    assetTypeNotifier.dispose();
    legacyIcon.dispose();
    aIconBg.dispose();
    aIconFg.dispose();
    aIconFgMono.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _titleBar(
          context,
          platformNotifier: platformNotifier,
          assetTypeNotifier: assetTypeNotifier,
          legacyIcon: legacyIcon,
          aIconBg: aIconBg,
          aIconFg: aIconFg,
          aIconFgMono: aIconFgMono,
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: platformNotifier,
        builder: (_, TargetPlatformType platform, _) {
          return IndexedStack(
            index: platform.index,
            children: [
              AndroidScreen(
                assetTypeNotifier,
                legacyIcon: legacyIcon,
                aIconBg: aIconBg,
                aIconFg: aIconFg,
                aIconFgMono: aIconFgMono,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _titleBar(
    BuildContext context, {
    required ValueNotifier<TargetPlatformType> platformNotifier,
    required ValueNotifier<TargetAssetType> assetTypeNotifier,
    required TextEditingController legacyIcon,
    required TextEditingController aIconBg,
    required TextEditingController aIconFg,
    required TextEditingController aIconFgMono,
  }) {
    final loc = context.appLocalizations;
    return Row(
      spacing: AppTheme.defaultSpace,
      children: [
        ValueListenableBuilder(
          valueListenable: platformNotifier,
          builder: (_, TargetPlatformType type, _) {
            return SegmentedButton<TargetPlatformType>(
              segments: TargetPlatformType.values.map(
                (tpt) {
                  final label = switch (tpt) {
                    TargetPlatformType.android => loc.android,
                  };
                  return ButtonSegment(
                    value: tpt,
                    label: Text(label),
                  );
                },
              ).toList(),
              selected: {type},
              onSelectionChanged: (selected) =>
                  platformNotifier.value = selected.single,
            );
          },
        ),
        ValueListenableBuilder(
          valueListenable: assetTypeNotifier,
          builder: (_, TargetAssetType type, _) {
            return SegmentedButton<TargetAssetType>(
              segments: TargetAssetType.values.map(
                (tat) {
                  final label = switch (tat) {
                    TargetAssetType.icons => loc.launcherIcons,
                    TargetAssetType.splash => loc.splashScreen,
                  };
                  return ButtonSegment(
                    value: tat,
                    label: Text(label),
                  );
                },
              ).toList(),
              selected: {type},
              onSelectionChanged: (selected) =>
                  assetTypeNotifier.value = selected.single,
            );
          },
        ),
        const Spacer(),
        OutlinedButton.icon(
          icon: const Icon(Icons.save_rounded),
          label: Text(loc.generateFiles),
          onPressed: () => _pickOutputFolder(
            context,
            legacyIcon: legacyIcon,
            aIconBg: aIconBg,
            aIconFg: aIconFg,
            aIconFgMono: aIconFgMono,
          ),
        ),
        // IconButton(
        //   icon: const Icon(Icons.delete_outline_rounded),
        //   onPressed: () {},
        // ),
      ],
    );
  }

  bool _canClicOutputAction({
    required String legacyIconPath,
    required String aIconBgPath,
    required String aIconFgPath,
  }) {
    final hasLegacy = legacyIconPath.trim().isNotEmpty;
    final hasAIconBg = aIconBgPath.trim().isNotEmpty;
    final hasAIconFg = aIconFgPath.trim().isNotEmpty;
    return hasLegacy || (hasAIconBg && hasAIconFg);
  }

  Future<void> _pickOutputFolder(
    BuildContext context, {
    required TextEditingController legacyIcon,
    required TextEditingController aIconBg,
    required TextEditingController aIconFg,
    required TextEditingController aIconFgMono,
  }) async {
    final legacyIconPath = legacyIcon.text.trim();
    final aIconBgPath = aIconBg.text.trim();
    final aIconFgPath = aIconFg.text.trim();
    final aIconFgmPath = aIconFgMono.text.trim();

    final canClicOutputAction = _canClicOutputAction(
      legacyIconPath: legacyIconPath,
      aIconBgPath: aIconBgPath,
      aIconFgPath: aIconFgPath,
    );

    if (!canClicOutputAction) {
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
}
