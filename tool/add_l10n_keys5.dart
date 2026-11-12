// Adds the guest-facing copy used before a member signs in.
//
// Run: dart run tool/add_l10n_keys5.dart
import 'dart:convert';
import 'dart:io';

/// key -> [english, arabic]
const Map<String, List<String>> _messages = {
  'wf_greeting_plain': ['Good evening', 'مساء الخير'],
  'wf_guest_member': ['Wefaq member', 'عضو وفاق'],
};

void main() {
  _merge('lib/l10n/app_en.arb', 0);
  _merge('lib/l10n/app_ar.arb', 1);
  stdout.writeln('Wefaq copy updated.');
}

void _merge(String path, int languageIndex) {
  final file = File(path);
  final contents = file.readAsStringSync();
  final decoded = jsonDecode(contents) as Map<String, dynamic>;

  final lines = <String>[];
  for (final entry in _messages.entries) {
    if (decoded.containsKey(entry.key)) continue;
    lines.add(
      '  ${jsonEncode(entry.key)}: ${jsonEncode(entry.value[languageIndex])},',
    );
  }

  if (lines.isEmpty) {
    stdout.writeln('$path: already up to date');
    return;
  }

  final trimmed = contents.trimRight();
  final closing = trimmed.lastIndexOf('}');
  final before = trimmed.substring(0, closing).trimRight();
  final prefix = before.endsWith(',') ? before : '$before,';
  final merged =
      '$prefix\n${lines.join('\n').replaceFirst(RegExp(r',$'), '')}\n}\n';

  final validated = jsonDecode(merged) as Map<String, dynamic>;
  if (validated.length != decoded.length + lines.length) {
    throw StateError('Unexpected key count for $path: ${validated.length}');
  }

  file.writeAsStringSync(merged);
  stdout.writeln('$path: +${lines.length} keys');
}
