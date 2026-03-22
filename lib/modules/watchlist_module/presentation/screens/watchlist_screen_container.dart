import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_list_app/modules/watchlist_module/datasource/datasource/watchlist_stream_datasource.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/repository/watch_list_data_repository_impl.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/screens/watchlist_screen.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/state/bloc/watchlist_bloc.dart';

class WatchlistScreenContainer extends StatelessWidget {
  const WatchlistScreenContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        RepositoryProvider(create: (context) => WatchlistStreamDatasource()),
        RepositoryProvider(
          create: (context) => WatchListDataRepositoryImpl(
            datasource: context.read<WatchlistStreamDatasource>(),
          ),
        ),
        BlocProvider(
          create: (context) => WatchlistBloc(
            repository: context.read<WatchListDataRepositoryImpl>(),
          ),
        ),
      ],
      child: const WatchlistScreen(),
    );
  }
}
