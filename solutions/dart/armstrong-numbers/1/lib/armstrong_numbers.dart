import 'dart:math';

class ArmstrongNumbers {
  bool isArmstrongNumber(String number) =>
      number
          .split('')
          .map((digit) => BigInt.from(int.parse(digit)).pow(number.length))
          .fold(BigInt.zero, (total, current) => total + current)
          .toString() ==
      number;
}
