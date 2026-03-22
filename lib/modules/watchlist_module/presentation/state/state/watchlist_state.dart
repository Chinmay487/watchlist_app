import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';

abstract class WatchlistState {
  final String message;
  WatchlistState({required this.message});
}

class InitialState extends WatchlistState {
  InitialState({required super.message});
}

class LoadingState extends WatchlistState {
  LoadingState({required super.message});
}

class SuccessState extends WatchlistState {
  WatchListEntity? data;

  SuccessState({required super.message, required this.data});
}

class FailureState extends WatchlistState {
  FailureState({required super.message});
}
