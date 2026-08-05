int score(String word) => word
    .toUpperCase()
    .split('')
    .fold(0, (total, char) => total + (_wordsScore[char] ?? 0));

final _wordsScore = <String, int>{
  for (final word in _wordsWithOneScore) word: 1,
  for (final word in _wordsWithTwoScore) word: 2,
  for (final word in _wordsWithThreeScore) word: 3,
  for (final word in _wordsWithFourScore) word: 4,
  for (final word in _wordsWithFinveScore) word: 5,
  for (final word in _wordsWithSixScore) word: 8,
  for (final word in _wordsWithSevenScore) word: 10,
};

const _wordsWithTwoScore = <String>['D', 'G'];
const _wordsWithThreeScore = <String>['B', 'C', 'M', 'P'];
const _wordsWithFourScore = <String>['F', 'H', 'V', 'W', 'Y'];
const _wordsWithFinveScore = <String>['K'];
const _wordsWithSixScore = <String>['J', 'X'];
const _wordsWithSevenScore = <String>['Q', 'Z'];
const _wordsWithOneScore = <String>[
  'A',
  'E',
  'I',
  'O',
  'U',
  'L',
  'N',
  'R',
  'S',
  'T',
];