class WatchListEntity {
  List<StockWatchListItemEntity> watchlistData = [];
  List<WatchListItemEntity> indexData = [];

  WatchListEntity({required this.watchlistData, required this.indexData});
}

class StockWatchListItemEntity {
  String? id;
  String? title;
  List<WatchListItemEntity>? watchlistData;

  StockWatchListItemEntity({this.id, this.title, this.watchlistData});
}

class WatchListItemEntity {
  String? id;
  String? entityName;
  String? exchangeName;
  String? type;
  double? lastClosingPrice;
  double? currentPrice;
  double? difference;
  double? percentage;

  WatchListItemEntity({
    this.id,
    this.entityName,
    this.exchangeName,
    this.type,
    this.lastClosingPrice,
    this.currentPrice,
    this.difference,
    this.percentage,
  });
}
