
class WatchListDataModel {
  String? message;
  List<StockWatchListItem>? stockWatchListData;
  List<WatchListItem>? indexData;

  WatchListDataModel({this.message, this.stockWatchListData, this.indexData});

  WatchListDataModel.fromJson( {Map<String, dynamic>? json}) {
    message = json?["message"];
    stockWatchListData = [];
    indexData = [];
    if (json?["watchList"] is List) {
      for (Map<String, dynamic> item in json?["watchList"] ?? []) {
        stockWatchListData!.add(StockWatchListItem.fromJson(json: item));
      }
    }
    if (json?["indexList"] is List) {
      for (Map<String, dynamic> item in json?["indexList"] ?? []) {
        indexData!.add(WatchListItem.fromJson(json: item));
      }
    }
  }
}

class StockWatchListItem {
  String? id;
  String? title;
  List<WatchListItem>? watchlistData;

  StockWatchListItem({this.id, this.title, this.watchlistData});

  StockWatchListItem.fromJson({Map<String, dynamic>? json}) {
    id = json?["id"];
    title = json?["title"];
    watchlistData = [];
    if (json?["stocks"] is List) {
      for (Map<String, dynamic> item in json?["stocks"] ?? []) {
        watchlistData!.add(WatchListItem.fromJson(json: item));
      }
    }
  }
}

class WatchListItem {
  String? id;
  String? entityName;
  String? exchangeName;
  String? type;
  double? lastClosingPrice;
  double? currentPrice;
  double? difference;
  double? percentage;

  WatchListItem({
    this.id,
    this.entityName,
    this.exchangeName,
    this.type,
    this.lastClosingPrice,
    this.currentPrice,
    this.difference,
    this.percentage,
  });

  WatchListItem.fromJson({Map<String, dynamic>? json}) {
    id = json?["id"];
    entityName = json?["entityName"];
    exchangeName = json?["exchangeName"];
    type = json?["type"];
    lastClosingPrice = json?["lastClosingPrice"];
    currentPrice = json?["currentPrice"];
    difference = json?["difference"];
    percentage = json?["percentage"];
  }
}
