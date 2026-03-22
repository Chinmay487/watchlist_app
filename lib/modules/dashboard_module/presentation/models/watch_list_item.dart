class WatchListItem {
  final String entityName;
  final String exchangeName;
  final String type;
  final double lastClosingPrice;
  final double currentPrice;
  final double tick;
  final double difference;
  final double percentage;

  const WatchListItem({
    required this.entityName,
    required this.exchangeName,
    required this.type,
    required this.lastClosingPrice,
    required this.currentPrice,
    required this.tick,
    required this.difference,
    required this.percentage,
  });
}
