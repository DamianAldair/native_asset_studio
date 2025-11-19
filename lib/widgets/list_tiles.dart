import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../themes.dart';
import '../utils/extensions/build_context.dart';

class ColorPickerListTile extends StatelessWidget {
  final ValueNotifier<Color?>? controller;
  final String title;

  const ColorPickerListTile({
    super.key,
    this.controller,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: .zero,
      title: Text(title),
      trailing: Row(
        spacing: AppTheme.defaultSpace,
        mainAxisSize: .min,
        children: [
          ValueListenableBuilder(
            valueListenable: controller ?? ValueNotifier(null),
            builder: (_, color, _) {
              return Container(
                height: 25.0,
                width: 50.0,
                decoration: BoxDecoration(
                  borderRadius: AppTheme.borderRadius,
                  color: color,
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => _selectColor(context, controller),
          ),
        ],
      ),
    );
  }

  Future<void> _selectColor(
    BuildContext context,
    ValueNotifier<Color?>? controller,
  ) {
    final loc = context.appLocalizations;
    return showDialog(
      context: context,
      builder: (_) {
        Color newColor = controller?.value ?? Colors.white;
        return AlertDialog(
          content: ColorPicker(
            pickerColor: newColor,
            onColorChanged: (c) => newColor = c,
          ),
          actions: [
            TextButton(
              child: Text(loc.cancel),
              onPressed: () => context.pop(),
            ),
            TextButton(
              child: Text(loc.unset),
              onPressed: () {
                controller?.value = null;
                context.pop();
              },
            ),
            TextButton(
              child: Text(loc.ok),
              onPressed: () {
                controller?.value = newColor;
                context.pop();
              },
            ),
          ],
        );
      },
    );
  }
}
