const String _zeroWidthSpace = '\u200B';

/// A break inside "3.5/5" would make right-to-left PDF text print "5/5.3".
final RegExp _breakInNumber = RegExp(r'(?<=\d\D)\u200B(?=\d)');

const Set<int> _emojiJoiners = <int>{0x200d, 0xfe0f};

/// Adds invisible opportunities around URL punctuation and inside unusually
/// long unbroken tokens. This preserves the visible report text while keeping
/// PDF and PNG content inside their safe horizontal margins in both directions.
String softWrapReportText(String text) {
  const int maximumUnbrokenRun = 28;
  const Set<int> breakAfterRunes = <int>{
    0x0023, // #
    0x0025, // %
    0x0026, // &
    0x002d, // -
    0x002e, // .
    0x002f, // /
    0x003a, // :
    0x003d, // =
    0x003f, // ?
    0x005f, // _
    0x007e, // ~
  };
  final StringBuffer buffer = StringBuffer();
  var unbrokenRunLength = 0;
  var previous = 0;

  for (final int rune in text.runes) {
    // A break inside a joined emoji would split it into its parts.
    if (unbrokenRunLength >= maximumUnbrokenRun &&
        !_emojiJoiners.contains(rune) &&
        !_emojiJoiners.contains(previous)) {
      buffer.write(_zeroWidthSpace);
      unbrokenRunLength = 0;
    }
    buffer.writeCharCode(rune);
    previous = rune;
    if (rune == 0x000a || rune == 0x000d || rune == 0x0020 || rune == 0x0009) {
      unbrokenRunLength = 0;
      continue;
    }
    if (rune == 0x200b || breakAfterRunes.contains(rune)) {
      buffer.write(_zeroWidthSpace);
      unbrokenRunLength = 0;
      continue;
    }
    unbrokenRunLength += 1;
  }
  return buffer.toString().replaceAll(_breakInNumber, '');
}
