import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/actions/watchlist_action.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/bloc/watchlist_bloc.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/state/watchlist_state.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/widgets/index_data_item.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/widgets/instrument_data.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    // tabController = TabController(length: tabOptions.length, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((value) {
      BlocProvider.of<WatchlistBloc>(context).add(LoadWatchList());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is InitialState || state is LoadingState) {
          return Center(child: CircularProgressIndicator());
        }
        if (state is FailureState) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [Text("No Data Found!")],
            ),
          );
        }
        if (state is SuccessState) {
          return Column(
            children: [
              SizedBox(height: 20.0),
              if (state.data?.indexData?.isNotEmpty ?? false)
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.1,
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: state.data?.indexData.length ?? 0,
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (BuildContext context, int index) {
                      return VerticalDivider();
                    },
                    itemBuilder: (context, index) {
                      return IndexDataItem(
                        currentItem: state.data!.indexData[index],
                      );
                    },
                  ),
                ),
              SizedBox(height: 20.0),
              if (state.data?.indexData.isNotEmpty ?? false)
                Expanded(
                  child: InstrumentData(
                    watchlistData: state.data?.watchlistData ?? [],
                  ),
                ),
            ],
          );
        }
        return Container();
      },
    );
  }
}





