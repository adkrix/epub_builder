/// Supported EPUB specification versions.
enum EpubVersion {
  /// EPUB 2 (2.0, 2.0.1).
  epub2,

  /// EPUB 3 (3.0, 3.0.1, 3.2).
  epub3,
}

/// Supported image MIME types and file extensions.
enum ImageMimeType {
  /// GIF image (`image/gif`).
  gif(extension: 'gif', mimeType: 'image/gif'),

  /// JPEG image (`image/jpeg`).
  jpeg(extension: 'jpeg', mimeType: 'image/jpeg'),

  /// PNG image (`image/png`).
  png(extension: 'png', mimeType: 'image/png'),

  /// SVG vector image (`image/svg+xml`).
  svg(extension: 'svg', mimeType: 'image/svg+xml'),

  /// WebP image (`image/webp`).
  webp(extension: 'webp', mimeType: 'image/webp');

  /// Standard MIME type string.
  final String mimeType;

  /// Default file extension without leading dot.
  final String extension;

  /// Creates an [ImageMimeType] with the given [mimeType] and [extension].
  const ImageMimeType({required this.mimeType, required this.extension});

  /// Finds an [ImageMimeType] matching the given MIME [type], or `null` if unsupported.
  static ImageMimeType? byType(String type) {
    try {
      return ImageMimeType.values.firstWhere((e) => e.mimeType == type);
    } catch (e) {
      return null;
    }
  }
}
