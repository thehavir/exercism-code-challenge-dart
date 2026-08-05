import 'dart:math';

/*
 * `compareTo` compares two values to determine their order.
 *
 * a.compareTo(b) returns:
 * - A negative number when a < b
 * - 0 when a == b
 * - A positive number when a > b
 *
 * sort((a, b) => a.compareTo(b)) sorts ascending:
 * [10, 3, 7] becomes [3, 7, 10].
 *
 * sort((a, b) => b.compareTo(a)) reverses the comparison, sorting
 * descending: [10, 3, 7] becomes [10, 7, 3].
*/

class HighScores {
  const HighScores(this._scores);

  final List<int> _scores;

  List<int> get scores => _scores;

  int latest() => _scores.last;

  int personalBest() => _scores.reduce(max);

  List<int> personalTopThree() {
    final scores = List<int>.from(_scores)..sort((a, b) => b.compareTo(a));
    return scores.take(3).toList();
  }
}
