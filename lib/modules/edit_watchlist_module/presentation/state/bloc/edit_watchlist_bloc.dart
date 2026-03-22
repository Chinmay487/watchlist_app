import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/domain/entity/edit_watchlist_data_entity.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/domain/repository/edit_watchlist_repository.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/state/actions/edit_watchlist_action.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/state/state/edit_watchlist_state.dart';

class EditWatchlistBloc extends Bloc<EditWatchlistAction, EditWatchlistState> {
  final EditWatchlistRepository repository;

  EditWatchlistBloc({required this.repository})
    : super(InitialState(message: "")) {
    on<GetWatchlistDataAction>(
      (event, emit) => onGetWatchlistDataAction(event, emit),
    );
    on<UpdateWatchListAction>(
      (event, emit) => onUpdateWatchListAction(event, emit),
    );
    on<UpdateLocalDataAction>(
      (event, emit) => onUpdateLocalDataAction(event, emit),
    );

    on<DeleteItemAction>((event, emit) => onDeleteItemAction(event, emit));
  }

  Future<void> onGetWatchlistDataAction(
    GetWatchlistDataAction event,
    Emitter<EditWatchlistState> emit,
  ) async {
    emit(LoadingState(message: "Fetching Watchlist Data"));

    try {
      EditWatchlistDataEntity editWatchlistDataEntity = await repository
          .getWatchlistData();
      emit(
        SuccessState(
          message: "Success",
          editWatchlistDataEntity: editWatchlistDataEntity,
          localWatchListData: [],
        ),
      );
    } catch (e) {
      emit(FailureState(message: "Failed to fetch data"));
    }
  }

  Future<void> onUpdateWatchListAction(
    UpdateWatchListAction event,
    Emitter<EditWatchlistState> emit,
  ) async {
    if (event.updatedTitle.replaceAll(" ", "").isEmpty) {
      emit(FailureState(message: "Title Required"));
      return;
    }

    emit(LoadingState(message: "Updating Watchlist Data"));

    try {
      List<String> updatedSequence = event.updatedList.map((
        EditWatchListItemEntity item,
      ) {
        return item.id!;
      }).toList();

      EditWatchlistDataEntity editWatchlistDataEntity = await repository
          .updateWatchlistData(
            watchlistId: event.watchlistId,
            updatedSequence: updatedSequence,
            updatedTitle: event.updatedTitle,
          );
      emit(UpdateSuccess(message: "Updated Successfully"));
    } catch (e) {
      emit(FailureState(message: "Failed to fetch data"));
    }
  }

  void onUpdateLocalDataAction(
    UpdateLocalDataAction event,
    Emitter<EditWatchlistState> emit,
  ) {
    SuccessState oldState = state as SuccessState;

    int oldIndex = event.oldIndex;
    int newIndex = event.newIndex;

    List<EditWatchListItemEntity> localWatchListData = event.existingList;

    EditWatchListItemEntity item = localWatchListData.removeAt(oldIndex);
    localWatchListData.insert(newIndex, item);
    emit(
      SuccessState(
        message: "",
        editWatchlistDataEntity: oldState.editWatchlistDataEntity,
        localWatchListData: localWatchListData,
      ),
    );
  }

  void onDeleteItemAction(
    DeleteItemAction event,
    Emitter<EditWatchlistState> emit,
  ) async {
    emit(LoadingState(message: "Updating Watchlist Data"));

    try {
      EditWatchlistDataEntity editWatchlistDataEntity = await repository
          .deleteItemFromWatchList(
            watchlistId: event.watchlistId,
            entityId: event.entiryId,
          );
      emit(UpdateSuccess(message: "Updated Successfully"));
    } catch (e) {}
  }
}
