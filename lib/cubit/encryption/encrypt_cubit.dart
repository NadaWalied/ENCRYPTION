import 'dart:math' as math;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'encrypt_state.dart';

class EncryptionCubit extends Cubit<EncryptionState> {
  EncryptionCubit() : super(const EncryptionState());

  static EncryptionCubit get(context) => BlocProvider.of(context);

  void changeAlgorithm(String algo) {
    emit(state.copyWith(
      selectedAlgorithm: algo,
      breakCandidates: [],
      foundKey: '',
      resultText: '',
    ));
  }

  String _normalize(String s) {
    return s.replaceAll(' ', '').toUpperCase();
  }

  static const String _alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';

  // ---------  Caesar Cipher ----------
  String caesarEncrypt(String plain, int shift) {
    final sb = StringBuffer();
    for (var ch in plain.toUpperCase().runes) {
      final c = String.fromCharCode(ch);
      if (_alphabet.contains(c)) {
        final index = _alphabet.indexOf(c);
        final newIndex = (index + shift) % _alphabet.length;
        sb.write(_alphabet[newIndex]);
      } else {
        sb.write(c);
      }
    }
    return sb.toString();
  }

  String caesarDecrypt(String cipher, int shift) {
    return caesarEncrypt(cipher, _alphabet.length - (shift % _alphabet.length));
  }

  List<Map<String, dynamic>> caesarBreak(String cipher) {
    final results = <Map<String, dynamic>>[];
    for (var s = 0; s < _alphabet.length; s++) {
      results.add({'shift': s, 'plain': caesarDecrypt(cipher, s)});
    }
    return results;
  }

  // ---------  Vigenere Cipher ----------
  String vigenereEncrypt(String plain, String key) {
    final kp = _normalize(key);
    if (kp.isEmpty) return plain;
    final sb = StringBuffer();
    int j = 0;
    for (var ch in plain.toUpperCase().runes) {
      final c = String.fromCharCode(ch);
      if (_alphabet.contains(c)) {
        final pIndex = _alphabet.indexOf(c);
        final kIndex = _alphabet.indexOf(kp[j % kp.length]);
        final newIndex = (pIndex + kIndex) % _alphabet.length;
        sb.write(_alphabet[newIndex]);
        j++;
      } else {
        sb.write(c);
      }
    }
    return sb.toString();
  }

  String vigenereDecrypt(String cipher, String key) {
    final kp = _normalize(key);
    if (kp.isEmpty) return cipher;
    final sb = StringBuffer();
    int j = 0;
    for (var ch in cipher.toUpperCase().runes) {
      final c = String.fromCharCode(ch);
      if (_alphabet.contains(c)) {
        final cIndex = _alphabet.indexOf(c);
        final kIndex = _alphabet.indexOf(kp[j % kp.length]);
        final newIndex = (cIndex - kIndex + _alphabet.length) % _alphabet.length;
        sb.write(_alphabet[newIndex]);
        j++;
      } else {
        sb.write(c);
      }
    }
    return sb.toString();
  }

  String vigenereRecoverKey(String cipher, String plaintext) {
    final c = _normalize(cipher);
    final p = _normalize(plaintext);
    final minLen = c.length < p.length ? c.length : p.length;
    if (minLen == 0) return '';
    final sb = StringBuffer();
    for (var i = 0; i < minLen; i++) {
      final cIndex = _alphabet.indexOf(c[i]);
      final pIndex = _alphabet.indexOf(p[i]);
      if (cIndex == -1 || pIndex == -1) continue;
      final kIndex = (cIndex - pIndex + _alphabet.length) % _alphabet.length;
      sb.write(_alphabet[kIndex]);
    }
    return sb.toString();
  }

  // ---------  Rail Fence Cipher ----------
  String railFenceEncrypt(String plain, int rails) {
    if (rails <= 1) return plain;
    final text = _normalize(plain);
    final rows = List<StringBuffer>.generate(rails, (_) => StringBuffer());
    int r = 0, dir = 1;
    for (var ch in text.runes) {
      rows[r].writeCharCode(ch);
      r += dir;
      if (r == 0 || r == rails - 1) dir *= -1;
    }
    final sb = StringBuffer();
    for (var row in rows) sb.write(row.toString());
    return sb.toString();
  }

  String railFenceDecrypt(String cipher, int rails) {
    if (rails <= 1) return cipher;
    final text = _normalize(cipher);
    final n = text.length;

    final railMap = List.generate(rails, (_) => List.filled(n, false));
    int r = 0, dir = 1;
    for (int i = 0; i < n; i++) {
      railMap[r][i] = true;
      r += dir;
      if (r == 0 || r == rails - 1) dir *= -1;
    }

    final railsChars = List<List<int>>.generate(rails, (_) => []);
    int idx = 0;
    for (int i = 0; i < rails; i++) {
      for (int j = 0; j < n; j++) {
        if (railMap[i][j]) {
          railsChars[i].add(text.codeUnitAt(idx++));
        }
      }
    }

    final sb = StringBuffer();
    r = 0;
    dir = 1;
    final ptrs = List<int>.filled(rails, 0);
    for (var i = 0; i < n; i++) {
      sb.writeCharCode(railsChars[r][ptrs[r]++]);
      r += dir;
      if (r == 0 || r == rails - 1) dir *= -1;
    }

    return sb.toString();
  }

  List<Map<String, dynamic>> railFenceBreakEncrypt(String plain) {
    final results = <Map<String, dynamic>>[];
    final cleanText = _normalize(plain);
    for (var r = 2; r <= 25; r++) {
      results.add({'rails': r, 'cipher': railFenceEncrypt(cleanText, r)});
    }
    return results;
  }

  List<Map<String, dynamic>> railFenceBreakDecrypt(String cipher) {
    final results = <Map<String, dynamic>>[];
    final cleanCipher = _normalize(cipher);
    for (var r = 2; r <= 25; r++) {
      results.add({'rails': r, 'plain': railFenceDecrypt(cleanCipher, r)});
    }
    return results;
  }

  // -------- واجهة الاستخدام ----------
  void encrypt(String text, String keyOrNum) {
    emit(state.copyWith(loading: true));
    String res = '';
    if (state.selectedAlgorithm == 'Caesar Cipher') {
      final shift = int.tryParse(keyOrNum) ?? 0;
      res = caesarEncrypt(text, shift);
      breakCipher(text, cipher: text, isEncrypt: true);
    } else if (state.selectedAlgorithm == 'Vigenere Cipher') {
      res = vigenereEncrypt(text, keyOrNum);
      breakCipher(text, cipher: text, isEncrypt: true);
    } else if (state.selectedAlgorithm == 'Rail Fence Cipher') {
      final rails = int.tryParse(keyOrNum) ?? 2;
      res = railFenceEncrypt(text, rails);
      breakCipher(text, cipher: text, isEncrypt: true);
    }
    emit(state.copyWith(resultText: res, loading: false));
  }

  void decrypt(String text, String keyOrNum) {
    emit(state.copyWith(loading: true));
    String res = '';
    if (state.selectedAlgorithm == 'Caesar Cipher') {
      final shift = int.tryParse(keyOrNum) ?? 0;
      res = caesarDecrypt(text, shift);
      breakCipher(text, cipher: text, isEncrypt: false);
    } else if (state.selectedAlgorithm == 'Vigenere Cipher') {
      res = vigenereDecrypt(text, keyOrNum);
      breakCipher(text, cipher: text, isEncrypt: false);
    } else if (state.selectedAlgorithm == 'Rail Fence Cipher') {
      final rails = int.tryParse(keyOrNum) ?? 2;
      res = railFenceDecrypt(text, rails);
      breakCipher(text, cipher: text, isEncrypt: false);
    }
    emit(state.copyWith(resultText: res, loading: false));
  }

  // --------- كسر الشفرات ----------
  void breakCipher(String text,
      {String knownPlaintext = '', required String cipher, required bool isEncrypt}) {
    emit(state.copyWith(loading: true, breakCandidates: [], foundKey: ''));

    if (state.selectedAlgorithm == 'Caesar Cipher') {
      final candidates = caesarBreak(text);
      final list = candidates
          .map((e) => 'Shift=${e['shift']}: ${e['plain']}')
          .toList();
      emit(state.copyWith(breakCandidates: list, loading: false));
    } else if (state.selectedAlgorithm == 'Vigenere Cipher') {
      if (knownPlaintext.trim().isNotEmpty) {
        final keyStream = vigenereRecoverKey(text, knownPlaintext);
        emit(state.copyWith(
            foundKey: keyStream,
            breakCandidates: [keyStream],
            loading: false));
      } else {
        emit(state.copyWith(
            breakCandidates: ['⚠️ Provide known plaintext to recover key'],
            loading: false));
      }
    } else if (state.selectedAlgorithm == 'Rail Fence Cipher') {
      final candidates =
      isEncrypt ? railFenceBreakEncrypt(text) : railFenceBreakDecrypt(text);
      final list = candidates
          .map((e) => isEncrypt
          ? 'Rails=${e['rails']}: ${e['cipher']}'
          : 'Rails=${e['rails']}: ${e['plain']}')
          .toList();
      emit(state.copyWith(breakCandidates: list, loading: false));
    } else {
      emit(state.copyWith(breakCandidates: ['❌ Not supported'], loading: false));
    }
  }
}


