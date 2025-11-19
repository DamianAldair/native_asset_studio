extension StringNullableX on String? {
  bool get isEmptyOrNull {
    if (this == null) return true;
    if (this!.isEmpty) return true;
    return false;
  }

  bool get isNotEmptyAndNotNull => !isEmptyOrNull;
}
