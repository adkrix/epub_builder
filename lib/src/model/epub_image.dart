import 'const.dart';

/// Represents an image asset embedded in an [EpubBook].
class EpubImage {
  /// Raw binary bytes of the image file.
  final List<int> bytes;

  /// MIME type and file extension descriptor of the image.
  final ImageMimeType type;

  /// Optional custom file name (without extension).
  final String? name;

  /// Creates an [EpubImage] from raw [bytes] and image [type].
  EpubImage({required this.bytes, required this.type, this.name});

  /// Deterministic hex identifier derived from [name] and [bytes].
  String get id => Object.hash(name, bytes).toRadixString(16);

  /// File name including extension (e.g. `'cover.jpeg'`).
  String get filename => '${name ?? id}.${type.extension}';
}
