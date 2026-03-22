import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';

abstract class WatchListDataRepository {

  Stream<WatchListEntity?> getWatchlistData();

}