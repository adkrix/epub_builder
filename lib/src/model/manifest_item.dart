/// Represents a single `<item>` entry in the OPF `<manifest>`.
class ManifestItem {
  /// Unique identifier referenced by `<spine>` items.
  final String id;

  /// Relative path to the resource inside the EPUB root.
  final String href;

  /// MIME media type of the resource.
  final String mediaType;

  /// Optional ID of an associated SMIL media overlay document.
  final String? mediaOverlay;

  /// Optional ID of a fallback manifest item.
  final String? fallback;

  /// Optional space-separated EPUB 3 item properties (e.g. `'nav'`, `'cover-image'`).
  final String? properties;

  /// Creates a [ManifestItem] with the required [id], [href], and [mediaType].
  const ManifestItem({
    required this.id,
    required this.href,
    required this.mediaType,
    this.mediaOverlay,
    this.fallback,
    this.properties,
  });

  /// Returns the XML attribute map for serializing this `<item>`.
  Map<String, String> get attributes {
    return {
      'id': id,
      'href': href,
      'media-type': mediaType,
      if (mediaOverlay != null) 'media-overlay': mediaOverlay!,
      if (fallback != null) 'fallback': fallback!,
      if (properties != null) 'properties': properties!,
    };
  }

  @override
  String toString() => 'ManifestItem($id, $mediaType, $href)';
}
