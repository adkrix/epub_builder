import 'package:uuid/uuid.dart';

/// Dublin Core and EPUB package metadata for an [EpubBook].
class Metadata {
  /// Publication title (`dc:title`).
  final String title;

  /// List of publication authors/creators (`dc:creator`).
  late final List<String> creators;

  late final String _identifier;

  /// Primary publication language tag (`dc:language`).
  final String language;

  /// Optional publication description (`dc:description`).
  String? description;

  /// Optional publication date string (`dc:date`).
  String? published;

  /// Creates a [Metadata] instance, generating a random UUID if [identifier] is omitted.
  Metadata({
    required this.title,
    this.description,
    this.published,
    required List<String> authors,
    String? identifier,
    required this.language,
  }) {
    _identifier = identifier ?? 'urn:uuid:${Uuid().v4()}';
    creators = authors.isNotEmpty ? authors : ['Epub Builder'];
  }

  /// Unique publication identifier (`dc:identifier`).
  String get identifier => _identifier;

  /// Factory helper to create [Metadata] with default language `'en'`.
  factory Metadata.create(
    String title,
    List<String> authors, {
    String? description,
    String? published,
    String? identifier,
    String language = 'en',
  }) {
    final metadata = Metadata(
      title: title,
      authors: authors,
      description: description,
      published: published,
      identifier: identifier,
      language: language,
    );
    return metadata;
  }
}
