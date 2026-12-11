import 'manifest_item.dart';
import 'epub_chapter.dart';
import 'epub_image.dart';
import 'spine_item.dart';
import 'metadata.dart';

/// Represents an EPUB publication with its metadata, manifest, spine, and chapters.
class EpubBook {
  /// List of resource items included in the OPF `<manifest>`.
  final List<ManifestItem> manifest;

  /// Publication metadata such as title, authors, language, and identifier.
  final Metadata metadata;

  /// Ordered list of reading items in the OPF `<spine>`.
  final List<SpineItem> spine;

  /// Top-level chapters of the book.
  final List<EpubChapter> chapters;

  /// Optional heading displayed at the top of the table of contents (`nav.xhtml`).
  final String? navigationTitle;

  /// CSS stylesheet content written to `EPUB/styles.css`.
  final String cssContent;

  /// Optional cover image for the book.
  final EpubImage? coverImage;

  /// Whether `nav.xhtml` should be included as a readable page in the `<spine>`.
  final bool navigationInSpine;

  /// Creates an [EpubBook] from pre-built components.
  EpubBook({
    required this.manifest,
    required this.metadata,
    required this.spine,
    required this.chapters,
    this.navigationTitle,
    this.cssContent = '',
    this.coverImage,
    this.navigationInSpine = false,
  });

  /// Creates a new empty [EpubBook] with the specified metadata and options.
  factory EpubBook.create({
    required String title,
    required List<String> authors,
    String? description,
    String? published,
    String? identifier,
    String language = 'en',
    String cssContent = '',
    EpubImage? coverImage,
    String? navigationTitle,
    bool navigationInSpine = false,
  }) {
    return EpubBook(
      manifest: <ManifestItem>[],
      metadata: Metadata.create(
        title,
        authors,
        description: description,
        published: published,
        language: language,
        identifier: identifier,
      ),
      spine: <SpineItem>[],
      chapters: <EpubChapter>[],
      cssContent: cssContent,
      coverImage: coverImage,
      navigationTitle: navigationTitle,
      navigationInSpine: navigationInSpine,
    );
  }

  /// Adds a top-level [chapter] and registers its manifest items in the book.
  void addChapter(EpubChapter chapter) {
    chapters.add(chapter);
    manifest.addAll(chapter.manifestItems);
  }

  /// Unique publication identifier (e.g. UUID or ISBN).
  String get identifier => metadata.identifier;

  /// Book title.
  String get title => metadata.title;

  /// Optional book description or synopsis.
  String? get description => metadata.description;

  /// List of book creators/authors.
  List<String> get authors => metadata.creators;

  /// Primary language code of the book (e.g. `'en'`, `'ru'`).
  String get language => metadata.language;

  /// Optional publication date string.
  String? get published => metadata.published;
}
