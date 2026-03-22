import 'package:watch_list_app/modules/edit_watchlist_module/datasource/datasource/edit_watchlist_datasource.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/delete_item_from_watchlist_request_model.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/update_watchlist_data_request_model.dart';
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';
import 'package:watch_list_app/utils/hardcoded_data.dart';

class EditWatchlistApiDatasource extends EditWatchlistDatasource {
  @override
  Future<WatchListDataModel?> getWatchlistData() async {
    // await Future.delayed(const Duration(seconds: 2));
    return WatchListDataModel.fromJson(json: hardCodedWatchlistData);
  }

  @override
  Future<WatchListDataModel?> updateWatchlistData({
    required UpdateWatchlistDataRequestModel requestData,
  }) async {
    // await Future.delayed(const Duration(seconds: 2));

    List<String> updatedSequence = requestData.updatedSequence;
    String watchlistId = requestData.watchlistId;
    String updatedTitle = requestData.updatedTitle;

    Map<String, dynamic> currentWatchlistData =
        hardCodedWatchlistData["watchList"].firstWhere((
          Map<String, dynamic> item,
        ) {
          return item["id"] == watchlistId;
        });

    currentWatchlistData["title"] = updatedTitle;

    List<Map<String, dynamic>> stockData = [];
    for (String currentId in updatedSequence) {
      for (Map<String, dynamic> item in currentWatchlistData["stocks"]) {
        if (currentId == item["id"]) {
          stockData.add(item);
        }
      }
    }

    if (stockData.isNotEmpty) {
      currentWatchlistData["stocks"] = stockData;
    }

    // Map<String, dynamic> tempData = hardCodedWatchlistData;
    int index = hardCodedWatchlistData["watchList"].indexWhere((
      Map<String, dynamic> item,
    ) {
      return item["id"] == watchlistId;
    });

    hardCodedWatchlistData["watchList"][index] = currentWatchlistData;

    return WatchListDataModel.fromJson(json: hardCodedWatchlistData);
  }

  @override
  Future<WatchListDataModel?> deleteItemFromWatchList({
    required DeleteItemFromWatchlistRequestModel requestData,
  }) async {
    Map<String, dynamic> currentWatchlistData =
        hardCodedWatchlistData["watchList"].firstWhere((
          Map<String, dynamic> item,
        ) {
          return item["id"] == requestData.watchlistId;
        });

    int entityIndex = currentWatchlistData["stocks"].indexWhere((
      Map<String, dynamic> item,
    ) {
      return item["id"] == requestData.entityId;
    });

    currentWatchlistData["stocks"].removeAt(entityIndex);

    int currentWatchListItemIndex = hardCodedWatchlistData["watchList"]
        .indexWhere((Map<String, dynamic> item) {
          return item["id"] == requestData.watchlistId;
        });
    hardCodedWatchlistData["watchList"][currentWatchListItemIndex] =
        currentWatchlistData;
    return WatchListDataModel.fromJson(json: hardCodedWatchlistData);
  }
}
