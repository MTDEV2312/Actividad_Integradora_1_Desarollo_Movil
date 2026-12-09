import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Convierte etiquetas de texto enriquecido de Valorant-API (`<whitebold>`,
/// `<debuffred>`, `<teal>` cerradas con `</>`) en fragmentos `TextSpan`.
List<InlineSpan> parseValorantRichText(
  String text, {
  required TextStyle baseStyle,
  Color? whiteBoldColor,
}) {
  final tagPattern = RegExp(
    r'<([a-zA-Z0-9_.-]+)>(.*?)<\/[a-zA-Z0-9_.-]*>',
    dotAll: true,
  );
  final strayTagPattern = RegExp(r'<[^>]*>');

  final spans = <InlineSpan>[];
  var cursor = 0;

  for (final match in tagPattern.allMatches(text)) {
    if (match.start > cursor) {
      final plain = text.substring(cursor, match.start).replaceAll(
        strayTagPattern,
        '',
      );
      if (plain.isNotEmpty) {
        spans.add(TextSpan(text: plain, style: baseStyle));
      }
    }

    final tagName = (match.group(1) ?? '').toLowerCase();
    final innerText = (match.group(2) ?? '').replaceAll(strayTagPattern, '');
    if (innerText.isNotEmpty) {
      spans.add(
        TextSpan(
          text: innerText,
          style: _styleForTag(
            tagName,
            baseStyle: baseStyle,
            whiteBoldColor: whiteBoldColor,
          ),
        ),
      );
    }

    cursor = match.end;
  }

  if (cursor < text.length) {
    final trailing = text.substring(cursor).replaceAll(strayTagPattern, '');
    if (trailing.isNotEmpty) {
      spans.add(TextSpan(text: trailing, style: baseStyle));
    }
  }

  if (spans.isEmpty) {
    return [TextSpan(text: text.replaceAll(strayTagPattern, ''), style: baseStyle)];
  }
  return spans;
}

TextStyle _styleForTag(
  String tagName, {
  required TextStyle baseStyle,
  Color? whiteBoldColor,
}) {
  switch (tagName) {
    case 'whitebold':
      return baseStyle.copyWith(
        color: whiteBoldColor ?? AppColors.lightText,
        fontWeight: FontWeight.w700,
      );
    case 'debuffred':
      return baseStyle.copyWith(
        color: AppColors.valorantRed,
        fontWeight: FontWeight.w600,
      );
    case 'teal':
      return baseStyle.copyWith(
        color: AppColors.tealAccent,
        fontWeight: FontWeight.w600,
      );
    default:
      return baseStyle;
  }
}
