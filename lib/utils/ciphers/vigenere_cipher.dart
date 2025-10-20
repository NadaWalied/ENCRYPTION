class VigenereCipher {
  final String key;

  VigenereCipher(this.key);

  String encrypt(String text) {
    return _process(text, encryptMode: true);
  }

  String decrypt(String text) {
    return _process(text, encryptMode: false);
  }

  String process(String text, {bool decryptMode = false}) {
    return _process(text, encryptMode: !decryptMode);
  }

  String _process(String text, {required bool encryptMode}) {
    String result = '';
    int j = 0;
    String k = key.toUpperCase();

    for (int i = 0; i < text.length; i++) {
      String c = text[i];
      if (RegExp(r'[a-zA-Z]').hasMatch(c)) {
        bool isUpper = c == c.toUpperCase();
        int base = isUpper ? 65 : 97;
        int textVal = c.codeUnitAt(0) - base;
        int keyVal = k[j % k.length].codeUnitAt(0) - 65;
        int newVal = encryptMode
            ? (textVal + keyVal) % 26
            : (textVal - keyVal + 26) % 26;
        result += String.fromCharCode(newVal + base);
        j++;
      } else {
        result += c;
      }
    }
    return result;
  }
}
