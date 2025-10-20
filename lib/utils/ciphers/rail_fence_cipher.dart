class RailFenceCipher {
  final int rails;

  RailFenceCipher({this.rails = 3});

  String encrypt(String text) {
    List<StringBuffer> fence = List.generate(rails, (_) => StringBuffer());
    int rail = 0;
    bool down = true;

    for (int i = 0; i < text.length; i++) {
      fence[rail].write(text[i]);
      if (rail == rails - 1) {
        down = false;
      } else if (rail == 0) {
        down = true;
      }
      rail += down ? 1 : -1;
    }

    return fence.map((e) => e.toString()).join();
  }

  String decrypt(String cipherText) {
    List<List<String>> rail = List.generate(rails, (_) => []);
    List<List<bool>> marker =
    List.generate(rails, (_) => List.filled(cipherText.length, false));

    int row = 0;
    bool down = true;

    for (int i = 0; i < cipherText.length; i++) {
      marker[row][i] = true;
      if (row == rails - 1) {
        down = false;
      } else if (row == 0) {
        down = true;
      }
      row += down ? 1 : -1;
    }

    int index = 0;
    for (int i = 0; i < rails; i++) {
      for (int j = 0; j < cipherText.length; j++) {
        if (marker[i][j] && index < cipherText.length) {
          rail[i].add(cipherText[index++]);
        }
      }
    }

    StringBuffer result = StringBuffer();
    row = 0;
    down = true;

    for (int i = 0; i < cipherText.length; i++) {
      result.write(rail[row].removeAt(0));
      if (row == rails - 1) {
        down = false;
      } else if (row == 0) {
        down = true;
      }
      row += down ? 1 : -1;
    }

    return result.toString();
  }

  String process(String text, {bool decryptMode = false}) {
    return decryptMode ? decrypt(text) : encrypt(text);
  }
}
