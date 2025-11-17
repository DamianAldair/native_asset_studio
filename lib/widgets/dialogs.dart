import 'package:flutter/material.dart';

import '../utils/extensions/build_context.dart';

class _BaseDialog extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final List<Widget> actions;

  const _BaseDialog({
    required this.icon,
    required this.title,
    required this.text,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) => AlertDialog(
    icon: Icon(icon),
    title: Text(title),
    content: Text(text),
    actions: actions,
  );
}

class InfoDialog extends StatelessWidget {
  final String text;

  const InfoDialog(
    this.text, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final loc = context.appLocalizations;
    return _BaseDialog(
      icon: Icons.info_outline_rounded,
      title: loc.info,
      text: text,
      actions: [
        TextButton(
          child: Text(loc.ok),
          onPressed: () => context.pop(),
        ),
      ],
    );
  }
}

class SuccessDialog extends StatelessWidget {
  final String text;

  const SuccessDialog(
    this.text, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final loc = context.appLocalizations;
    return _BaseDialog(
      icon: Icons.done_rounded,
      title: loc.done,
      text: text,
      actions: [
        TextButton(
          child: Text(loc.ok),
          onPressed: () => context.pop(),
        ),
      ],
    );
  }
}
