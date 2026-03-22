class EditWatchlistDataEntity {
  List<EditStockWatchListItemEntity> watchlistData = [];

  EditWatchlistDataEntity({required this.watchlistData});
}

class EditStockWatchListItemEntity {
  String? id;
  String? title;
  List<EditWatchListItemEntity> watchlistData;

  EditStockWatchListItemEntity({
    this.id,
    this.title,
    required this.watchlistData,
  });
}

class EditWatchListItemEntity {
  String? id;
  String? entityName;
  String? exchangeName;
  String? type;
  // double? lastClosingPrice;
  // double? currentPrice;
  // double? difference;
  // double? percentage;

  EditWatchListItemEntity({
    this.id,
    this.entityName,
    this.exchangeName,
    this.type,
    // this.lastClosingPrice,
    // this.currentPrice,
    // this.difference,
    // this.percentage,
  });
}
