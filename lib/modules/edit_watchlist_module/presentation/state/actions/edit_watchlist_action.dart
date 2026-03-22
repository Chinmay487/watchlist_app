import 'package:watch_list_app/modules/edit_watchlist_module/domain/entity/edit_watchlist_data_entity.dart';

abstract class EditWatchlistAction {}

class GetWatchlistDataAction extends EditWatchlistAction {}

class UpdateWatchListAction extends EditWatchlistAction {
  final List<EditWatchListItemEntity> updatedList;
  final String updatedTitle;
  final String watchlistId;

  UpdateWatchListAction({
    required this.updatedList,
    required this.updatedTitle,
    required this.watchlistId,
  });
}

class UpdateLocalDataAction extends EditWatchlistAction {
  final int oldIndex;
  final int newIndex;
  final List<EditWatchListItemEntity> existingList;

  UpdateLocalDataAction({
    required this.oldIndex,
    required this.newIndex,
    required this.existingList,
  });
}

class DeleteItemAction extends EditWatchlistAction {
  final String watchlistId;
  final String entiryId;

  DeleteItemAction({required this.watchlistId, required this.entiryId});
}

// class UpdateTitleAction extends EditWatchlistAction {
//   final String newTitle;
//   UpdateTitleAction({required this.newTitle});
// }
