// For converting 89 (decimal) to 1011001 (binnary) we need to devide 89 by 2 until the quotient is 0. Then we read remainders from right to left.
// For converting 1011001 (binnary) to 89 (decimal) we need to do:
// 
// = 1×2⁶ + 0×2⁵ + 1×2⁴ + 1×2³ + 0×2² + 0×2¹ + 1×2⁰
// = 64 + 16 + 8 + 1 = 89
// 
// Note that we start from right to left.

class EggCounter {
  int count(int number) {
    var eggs = 0;

    while (number > 0) {
      eggs += number % 2;
      
      // ~/ is integer division in Dart and it’s clearer than (number / 2).toInt().
      number ~/= 2;
    }

    return eggs;
  }
}
