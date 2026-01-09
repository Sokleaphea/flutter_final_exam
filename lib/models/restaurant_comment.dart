enum Star { one, two, three, four, five }

extension StarExtension on Star {
  String get displayNumber {
    switch (this) {
      case Star.one:
        return "1";
      case Star.two:
        return "2";
      case Star.three:
        return "3";
      case Star.four:
        return "4";
      case Star.five:
        return "5";
    }
  }
}

class RestaurantComment {
  final double stars;
  final String feedBack;
  const RestaurantComment({required this.stars, required this.feedBack});
}
