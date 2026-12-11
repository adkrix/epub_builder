/// Represents an internal navigation anchor within an [EpubChapter].
class EpubAnchor {
  late final String _hash;
  late final String _title;

  /// Creates an [EpubAnchor] with a target fragment [hash] and display [title].
  EpubAnchor({required String hash, required String title}) {
    _hash = hash.trim();
    _title = title.trim();
  }

  /// Fragment identifier without the leading `#`.
  String get hash => _hash;

  /// Display title shown in the table of contents.
  String get title => _title;

  /// Whether either [hash] or [title] is empty.
  bool get isEmpty => _hash.isEmpty || _title.isEmpty;

  /// Whether both [hash] and [title] are non-empty.
  bool get isNotEmpty => !isEmpty;
}
