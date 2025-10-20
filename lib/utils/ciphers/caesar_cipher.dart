class CaesarCipher {
  final int shift;

  CaesarCipher({this.shift = 3});

  String encrypt(String text) {
    return _process(text, shift);
  }

  String decrypt(String text) {
    return _process(text, 26 - shift);
  }

  String process(String text, {bool decryptMode = false}) {
    return decryptMode ? decrypt(text) : encrypt(text);
  }

  String _process(String text, int shiftValue) {
    return String.fromCharCodes(text.codeUnits.map((unit) {
      if (unit >= 65 && unit <= 90) {
        // Uppercase letters
        return ((unit - 65 + shiftValue) % 26) + 65;
      } else if (unit >= 97 && unit <= 122) {
        // Lowercase letters
        return ((unit - 97 + shiftValue) % 26) + 97;
      } else {
        return unit;
      }
    }));
  }
}
