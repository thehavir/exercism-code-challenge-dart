import 'package:collection/collection.dart';

class GameOfLife {
  GameOfLife(List<List<int>> input) : _input = input;

  final List<List<int>> _input;
  var _matrix = <List<int>>[];

  List<List<int>> matrix() => _matrix;

  void tick() {
    _matrix = List.generate(
      _input.length,
      (row) => List.generate(_input[row].length, (column) {
        final cell = _input[row][column];

        final neighborsSum =
            _input.valueAt(row - 1, column - 1) +
            _input.valueAt(row - 1, column) +
            _input.valueAt(row - 1, column + 1) +
            _input.valueAt(row, column - 1) +
            _input.valueAt(row, column + 1) +
            _input.valueAt(row + 1, column - 1) +
            _input.valueAt(row + 1, column) +
            _input.valueAt(row + 1, column + 1);

        return neighborsSum == 3 || (cell == 1 && neighborsSum == 2) ? 1 : 0;
      }),
    );
  }
}

extension on List<List<int>> {
  int valueAt(int row, int column) {
    if (row < 0 || row >= length || column < 0 || column >= this[row].length) {
      return 0;
    }

    return this[row][column];
  }
}
