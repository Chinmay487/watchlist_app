import 'dart:async';

import 'package:watch_list_app/modules/watchlist_module/datasource/datasource/watchlist_datasource.dart';
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/repository/watch_list_data_repository.dart';

class WatchListDataRepositoryImpl extends WatchListDataRepository {
  final WatchlistDatasource datasource;

  WatchListDataRepositoryImpl({required this.datasource});

  @override
  Stream<WatchListEntity?> getWatchlistData() {
    return datasource.getWatchlistData().map((item) {
      if (item != null) {
        return _getWatchListEntityFromModel(item);
      }
      return null;
    });
  }

  WatchListEntity _getWatchListEntityFromModel(WatchListDataModel model) {
    List<StockWatchListItemEntity> watchlistData = [];
    List<WatchListItemEntity> indexData = [];

    model.stockWatchListData?.forEach((StockWatchListItem item) {
      watchlistData.add(_getStockWatchListItemEntityfromModel(item));
    });
    model.indexData?.forEach((WatchListItem item) {
      indexData.add(_getWatchListItemEntityFromModel(item));
    });

    return WatchListEntity(watchlistData: watchlistData, indexData: indexData);
  }

  StockWatchListItemEntity _getStockWatchListItemEntityfromModel(
    StockWatchListItem model,
  ) {
    List<WatchListItemEntity> watchListItems = [];

    for (WatchListItem item in model.watchlistData ?? []) {
      watchListItems.add(_getWatchListItemEntityFromModel(item));
    }

    return StockWatchListItemEntity(
      id: model.id,
      title: model.title,
      watchlistData: watchListItems,
    );
  }

  WatchListItemEntity _getWatchListItemEntityFromModel(WatchListItem model) {
    return WatchListItemEntity(
      id: model.id,
      entityName: model.entityName,
      exchangeName: model.exchangeName,
      type: model.type,
      lastClosingPrice: model.lastClosingPrice,
      currentPrice: model.currentPrice,
      difference: model.difference,
      percentage: model.percentage,
    );
  }
}
