
import 'package:watch_list_app/modules/watchlist_module/datasource/datasource/watchlist_datasource.dart';
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';

import 'dart:math' show Random;

import 'package:watch_list_app/utils/hardcoded_data.dart';

class WatchlistStreamDatasource extends WatchlistDatasource {
  @override
  Stream<WatchListDataModel?> getWatchlistData() async* {

    // NOTE : For demo purpose using hardcoded mock data
    while (true) {
      await Future.delayed(const Duration(seconds: 1));

      List<Map<String, dynamic>> stockWatchlist = [];
      List<Map<String, dynamic>> indexWatchList = [];
      for (Map<String, dynamic> watchListData
          in hardCodedWatchlistData["watchList"]) {
        Map<String, dynamic> tempData = watchListData;
        List<Map<String, dynamic>> tempResult = [];
        for (Map<String, dynamic> stockData in watchListData["stocks"]) {
          Map<String, dynamic> updatedResult = randomizePrices(stockData);
          tempResult.add(updatedResult);
        }
        tempData["stocks"] = tempResult;
        stockWatchlist.add(tempData);
      }

      for (Map<String, dynamic> indexData
          in hardCodedWatchlistData["indexList"]) {
        Map<String, dynamic> updatedResult = randomizePrices(indexData);
        indexWatchList.add(updatedResult);
      }
      hardCodedWatchlistData["watchList"] = stockWatchlist;
      hardCodedWatchlistData["indexList"] = indexWatchList;
      hardCodedWatchlistData["message"] = "Success";
      yield WatchListDataModel.fromJson(json: hardCodedWatchlistData);
    }
  }

  Map<String, dynamic> randomizePrices(Map<String, dynamic> stock) {
    // print(stock.toString());
    double currentPrice = stock["currentPrice"];
    double lastClosingPrice = stock["lastClosingPrice"];
    Random random = Random();
    double movement = [-0.05, 0.0, 0.05][random.nextInt(3)];

    if (random.nextInt(10) == 0) {
      movement *= 2;
    }

    double newPrice = currentPrice + movement;

    if (newPrice <= 0) {
      newPrice = currentPrice;
    }

    double difference = newPrice - lastClosingPrice;

    double percent = lastClosingPrice == 0
        ? 0
        : (difference / lastClosingPrice) * 100;

    stock["currentPrice"] = newPrice;
    stock["difference"] = difference;
    stock["percentage"] = percent;

    return stock;
  }
}
