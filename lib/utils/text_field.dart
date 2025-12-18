import 'package:flutter/material.dart';

abstract class TextFieldUtil {
  static InputDecoration basicInputDecoration(
    String? label, {
    String? helper,
    bool helperSelectable = false,
    bool mandatory = false,
    bool showBorder = true,
    Widget Function()? suffixIconBuilder,
  }) => InputDecoration(
    label: () {
      if (label == null) return null;
      final buffer = StringBuffer(label);
      if (mandatory) buffer.write(' *');
      return Text(buffer.toString());
    }(),
    helper: () {
      if (helper == null) return null;
      final child = Text(helper);
      if (!helperSelectable) return child;
      return SelectableText(helper);
    }(),
    border: showBorder ? null : InputBorder.none,
    suffixIcon: suffixIconBuilder?.call(),
  );
}
