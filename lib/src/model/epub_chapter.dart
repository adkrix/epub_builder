import 'package:epub_builder/src/model/epub_anchor.dart';

import '../epub_defs.dart';
import 'manifest_item.dart';

/// Represents a chapter or subchapter in an [EpubBook].
class EpubChapter {
  String? _base;
  String? _lang;

  /// Chapter title used in headings and tables of contents.
  final String title;

  /// Inner HTML body content of the chapter.
  final String content;

  /// Nested subchapters under this chapter.
  final List<EpubChapter> children;

  /// Sub-section anchors within this chapter.
  final List<EpubAnchor> anchors;

  /// Complete XHTML document string for this chapter.
  String get html =>
      EpubDefs.bodyToXhtml(title: title, body: content, id: id, lang: _lang);

  String get _hash => Object.hash(title, content).toRadixString(16);

  /// Unique XML `id` attribute for this chapter.
  String get id => 'ch_${_base ?? _hash}';

  /// Sets a custom base file name (without extension) for this chapter.
  set base(String val) => _base = val;

  /// Base file name (without extension) used to generate hrefs and archive paths.
  String get base => _base ?? _hash;

  /// Sets the language code (`lang` / `xml:lang`) for this chapter's XHTML document.
  set lang(String val) => _lang = val;

  /// Language code assigned to this chapter, if any.
  String? get lang => _lang;

  /// Relative href to this chapter's XHTML file inside the EPUB root.
  String get href => EpubDefs.textHref(base);

  /// Relative href including the chapter heading fragment (`#id`).
  String get hrefAnchor => '$href#$id';

  /// Full archive path for this chapter's XHTML file.
  String get archpath => EpubDefs.textArchPath(base);

  /// Total recursive count of all descendant subchapters.
  int get childrenCount =>
      children.fold<int>(children.length, (prev, c) => prev + c.childrenCount);

  /// Creates an [EpubChapter] with raw HTML [content].
  EpubChapter({
    required this.title,
    required this.content,
    this.children = const [],
    this.anchors = const [],
  });

  /// Creates an [EpubChapter] from an HTML [body] string.
  factory EpubChapter.fromBodyHtml(String title, String body) {
    return EpubChapter(title: title, content: body, anchors: [], children: []);
  }

  /// Creates an [EpubChapter] by converting plain multiline [text] into HTML paragraphs.
  factory EpubChapter.fromBodyText(String title, String text) {
    final content = EpubDefs.textToBodyHtml(text);
    return EpubChapter(
      title: title,
      content: content,
      anchors: [],
      children: [],
    );
  }

  /// Appends an internal navigation anchor with [title] and fragment [hash].
  void addAnchor({required String title, required String hash}) {
    anchors.add(EpubAnchor(hash: hash, title: title));
  }

  /// Generates the OPF [ManifestItem] for this chapter.
  ManifestItem get manifestItem {
    return ManifestItem(id: id, href: href, mediaType: 'application/xhtml+xml');
  }

  /// Recursively collects [ManifestItem] entries for this chapter and all [children].
  List<ManifestItem> get manifestItems {
    final manifestItemList = <ManifestItem>[];
    final item = manifestItem;
    manifestItemList.add(item);

    for (var child in children) {
      manifestItemList.addAll(child.manifestItems);
    }
    return manifestItemList;
  }

  @override
  String toString() => 'Chapter($title, $href, $children)';
}
