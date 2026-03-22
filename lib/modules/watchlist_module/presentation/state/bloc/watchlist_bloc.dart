import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/repository/watch_list_data_repository.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/actions/watchlist_action.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/state/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistAction, WatchlistState> {
  final WatchListDataRepository repository;

  WatchlistBloc({required this.repository}) : super(InitialState(message: "")) {
    on<LoadWatchList>((event, emit) => onLoadWatchList(event, emit));
  }

  Future<void> onLoadWatchList(
    LoadWatchList event,
    Emitter<WatchlistState> emit,
  ) async {
    // Todo : listen to stream of data here
    // repository.getWatchlistData().listen((WatchListEntity? value) {
    // emit(SuccessState(message: "", data: value));
    //   //  emit.forEach(onData: );
    // });
    await emit.forEach(
      repository.getWatchlistData(),
      onData: (WatchListEntity? data) {
        return SuccessState(message: "", data: data);
      },
      onError: (error, stackTrace) {
        return FailureState(message: "Failed To Load Data");
      },
    );
  }

  // @override
  // Future<void> close() {
  //   // TODO : Handle logic to destroy streams here
  //   return super.close();
  // }
}
