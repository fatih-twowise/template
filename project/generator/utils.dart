extension StringExtension on String {
  String snakeToCamelCase() {
    final parts = split(RegExp('[-_]'));
    return parts.first.toLowerCase() +
        parts
            .skip(1)
            .map(
              (part) =>
                  part.isEmpty ? '' : part[0].toUpperCase() + part.substring(1),
            )
            .join();
  }
}
