class Etl {
  Map<String, int> transform(Map<String, List<String>> input) {
    final newMap = <String, int>{};
    input.forEach((key, values) {
      values.forEach((value) => newMap[value.toLowerCase()] = int.parse(key));
    });

    return newMap;
  }
}
