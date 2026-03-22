
import 'package:watch_list_app/shared/models/watch_list_data_model.dart';

abstract class WatchlistDatasource {
  Stream<WatchListDataModel?> getWatchlistData();
}