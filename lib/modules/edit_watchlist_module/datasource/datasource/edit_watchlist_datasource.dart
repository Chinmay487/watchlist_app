import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/delete_item_from_watchlist_request_model.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/update_watchlist_data_request_model.dart';
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';

abstract class EditWatchlistDatasource {
  Future<WatchListDataModel?> getWatchlistData();

  Future<WatchListDataModel?> updateWatchlistData({
    required UpdateWatchlistDataRequestModel requestData,
  });

  Future<WatchListDataModel?> deleteItemFromWatchList({
    required DeleteItemFromWatchlistRequestModel requestData,
  });
}
