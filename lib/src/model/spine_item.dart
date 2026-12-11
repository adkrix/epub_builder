/// Represents a single `<itemref>` entry in the OPF `<spine>`.
class SpineItem {
  /// ID reference matching a [ManifestItem.id].
  final String idref;

  /// Optional reading linearity flag (`true` for `'yes'`, `false` for `'no'`).
  final bool? linear;

  /// Creates a [SpineItem] referencing [idref].
  const SpineItem({required this.idref, this.linear});

  /// Returns the XML attribute map for serializing this `<itemref>`.
  Map<String, String> get attributes {
    return {
      if (linear != null) 'linear': linear! ? 'yes' : 'no',
      'idref': idref,
    };
  }
}
