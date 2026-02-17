// ignore_for_file: avoid_print, document_ignores

import 'dart:io';
import 'utils.dart'; // snakeToCamelCase metodunun burada olduğunu varsayıyorum

void main(List<String> folders) {
  const headerString = '''
// GENERATED CODE - DO NOT MODIFY BY HAND [asset_gen.dart]

mixin AssetConstants {\n''';

  final bodyString = StringBuffer();
  const footerString = '}';

  for (final folder in folders) {
    bodyString.write(generateFolderConstants(folder));
  }

  final result = headerString + bodyString.toString() + footerString;

  updateFile('../lib/core/utils/constants/asset_constants.dart', result);

  print('DONE.');
}

String generateFolderConstants(String folder) {
  final parts = folder
      .split(RegExp('[/_-]'))
      .where((part) => part.isNotEmpty)
      .toList();

  var camelFolder = '';
  for (var i = 0; i < parts.length; i++) {
    final word = parts[i].toLowerCase();
    if (i == 0) {
      camelFolder += word;
    } else {
      camelFolder += word[0].toUpperCase() + word.substring(1);
    }
  }

  final pathVariableName = '_${camelFolder}Path';

  final buffer = StringBuffer()
    ..write('  // $folder\n')
    ..write("  static const String $pathVariableName = 'assets/$folder';\n\n");

  final files = getFilesInFolder(folder);

  for (final file in files) {
    final dotIndex = file.lastIndexOf('.');
    final fileNameOnly = dotIndex != -1 ? file.substring(0, dotIndex) : file;

    var variableName = fileNameOnly.snakeToCamelCase();

    if (file.endsWith('.json')) {
      variableName = '${variableName}Lottie';
    }

    buffer.write(
      '''  static const String $variableName = '\$$pathVariableName/$file';\n''',
    );
  }

  buffer.write('\n');
  return buffer.toString();
}

List<String> getFilesInFolder(String folder) {
  final directory = Directory('../assets/$folder');

  if (!directory.existsSync()) {
    print('Warning: Directory not found: ${directory.path}');
    return [];
  }

  final files = directory
      .listSync()
      .whereType<File>()
      .map((file) => file.uri.pathSegments.last)
      .where((file) => file != '.DS_Store')
      .toList();

  if (files.any(
    (file) => file.split('.').first.toLowerCase().contains('json'),
  )) {
    throw Exception('File name should not include json keyword!');
  }

  files.sort();
  return files;
}

void updateFile(String path, String newContent) {
  final file = File(path);

  var existingContent = '';
  if (file.existsSync()) {
    existingContent = file.readAsStringSync();
  }

  if (existingContent == newContent) {
    print('No new changes detected.');
    return;
  }

  writeFile(path, newContent);
}

void writeFile(String path, String content) {
  File(path).writeAsStringSync(content);
}
