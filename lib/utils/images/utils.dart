import 'package:path/path.dart' as path;

String fullPath(String initialPath, String relativePath) {
  final separator = RegExp(r'[/\\]');
  final initial = initialPath.replaceAll(separator, path.separator);
  final relative = relativePath.replaceAll(separator, path.separator);
  return path.joinAll([
    ...initial.split(path.separator),
    ...relative.split(path.separator),
  ]);
}
