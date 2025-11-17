import 'package:flutter/material.dart';

abstract class TextFieldUtil {
  static InputDecoration basicInputDecoration(
    String? label, {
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
    border: showBorder ? null : InputBorder.none,
    suffixIcon: suffixIconBuilder?.call(),
  );
}
