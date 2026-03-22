import 'package:watch_list_app/modules/edit_watchlist_module/datasource/datasource/edit_watchlist_datasource.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/delete_item_from_watchlist_request_model.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/models/requests/update_watchlist_data_request_model.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/domain/entity/edit_watchlist_data_entity.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/domain/repository/edit_watchlist_repository.dart';
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';

class EditWatchlistRepositoryImpl extends EditWatchlistRepository {
  EditWatchlistDatasource datasource;
  EditWatchlistRepositoryImpl({required this.datasource});

  @override
  Future<EditWatchlistDataEntity> getWatchlistData() async {
    try {
      WatchListDataModel? response = await datasource.getWatchlistData();
      if (response != null) {
        return _getWatchListEntityFromModel(response);
      }
      return EditWatchlistDataEntity(watchlistData: []);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<EditWatchlistDataEntity> updateWatchlistData({
    required List<String> updatedSequence,
    required String updatedTitle,
    required String watchlistId,
  }) async {
    try {
      WatchListDataModel? response = await datasource.updateWatchlistData(
        requestData: UpdateWatchlistDataRequestModel(
          updatedSequence: updatedSequence,
          updatedTitle: updatedTitle,
          watchlistId: watchlistId,
        ),
      );
      if (response != null) {
        return _getWatchListEntityFromModel(response);
      }
      return EditWatchlistDataEntity(watchlistData: []);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<EditWatchlistDataEntity> deleteItemFromWatchList({
    required String watchlistId,
    required String entityId,
  }) async {
    try {
      WatchListDataModel? response = await datasource.deleteItemFromWatchList(
        requestData: DeleteItemFromWatchlistRequestModel(
          entityId: entityId,
          watchlistId: watchlistId,
        ),
      );
      if (response != null) {
        return _getWatchListEntityFromModel(response);
      }
      return EditWatchlistDataEntity(watchlistData: []);
    } catch (e) {
      rethrow;
    }
  }

  EditWatchlistDataEntity _getWatchListEntityFromModel(
    WatchListDataModel model,
  ) {
    List<EditStockWatchListItemEntity> watchlistData = [];

    model.stockWatchListData?.forEach((StockWatchListItem item) {
      watchlistData.add(_getEditStockWatchListItemEntityfromModel(item));
    });

    return EditWatchlistDataEntity(watchlistData: watchlistData);
  }

  EditStockWatchListItemEntity _getEditStockWatchListItemEntityfromModel(
    StockWatchListItem model,
  ) {
    List<EditWatchListItemEntity> watchListItems = [];

    for (WatchListItem item in model.watchlistData ?? []) {
      watchListItems.add(_getEditWatchListItemEntityFromModel(item));
    }

    return EditStockWatchListItemEntity(
      id: model.id,
      title: model.title,
      watchlistData: watchListItems,
    );
  }

  EditWatchListItemEntity _getEditWatchListItemEntityFromModel(
    WatchListItem model,
  ) {
    return EditWatchListItemEntity(
      id: model.id,
      entityName: model.entityName,
      exchangeName: model.exchangeName,
      type: model.type,
      // lastClosingPrice: model.lastClosingPrice,
      // currentPrice: model.currentPrice,
      // difference: model.difference,
      // percentage: model.percentage,
    );
  }
}
