import 'package:watch_list_app/modules/edit_watchlist_module/domain/entity/edit_watchlist_data_entity.dart';

class EditWatchlistState {
  final String message;
  EditWatchlistState({required this.message});
}

class InitialState extends EditWatchlistState {
  InitialState({required super.message});
}

class LoadingState extends EditWatchlistState {
  LoadingState({required super.message});
}

class SuccessState extends EditWatchlistState {
  final EditWatchlistDataEntity editWatchlistDataEntity;

  List<EditWatchListItemEntity> localWatchListData;

  SuccessState({
    required super.message,
    required this.editWatchlistDataEntity,
    required this.localWatchListData,
  });
}

class FailureState extends EditWatchlistState {
  FailureState({required super.message});
}

class UpdateSuccess extends EditWatchlistState {
  UpdateSuccess({required super.message});
}
