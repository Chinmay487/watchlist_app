import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/get_watchlist_data_request_model.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/update_watchlist_data_request_model.dart';
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';

abstract class EditWatchlistDatasource {
  Future<WatchListDataModel?> getWatchlistData({
    required GetWatchlistDataRequestModel requestData,
  });

  Future<WatchListDataModel?> updateWatchlistData({
    required UpdateWatchlistDataRequestModel requestData,
  });
}
