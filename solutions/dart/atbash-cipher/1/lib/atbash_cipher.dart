import 'package:collection/collection.dart';

class AtbashCipher {
  static const _alphabet = 'abcdefghijklmnopqrstuvwxyz';

  String encode(String input) => _translate(
    input,
  ).split('').slices(5).map((group) => group.join()).join(' ');

  String decode(String input) => _translate(input);

  String _translate(String input) =>
      input.toLowerCase().split('').map(_translateCharacter).nonNulls.join();

  String? _translateCharacter(String input) {
    if (input.isNumber) {
      return input;
    }

    final index = _alphabet.indexOf(input);
    if (index == -1) {
      return null;
    }

    return _alphabet[_alphabet.length - 1 - index];
  }
}

extension on String {
  bool get isNumber => int.tryParse(this) != null;
}
