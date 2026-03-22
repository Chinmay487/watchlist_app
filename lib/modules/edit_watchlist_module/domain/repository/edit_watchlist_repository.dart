// abstract class EditWatchlistRepository {
//   Future<dynamic> getWatchlistData({
//     required GetWatchlistDataRequestModel requestData,
//   });

//   Future<UpdateWatchlistResponseModel?> updateWatchlistData({
//     required UpdateWatchlistDataRequestModel requestData,
//   });
// }

import 'package:watch_list_app/modules/edit_watchlist_module/domain/entity/edit_watchlist_data_entity.dart';

abstract class EditWatchlistRepository {
  Future<EditWatchlistDataEntity> getWatchlistData();

  Future<EditWatchlistDataEntity> updateWatchlistData({
    required List<String> updatedSequence,
    required String updatedTitle,
    required String watchlistId,
  });

  Future<EditWatchlistDataEntity> deleteItemFromWatchList({
    required String watchlistId,
    required String entityId,
  });
}
