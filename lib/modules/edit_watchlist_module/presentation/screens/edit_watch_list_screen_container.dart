import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/datasource/datasource/edit_watchlist_api_datasource.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/domain/repository/edit_watchlist_repository_impl.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/screens/edit_watchlist_screen.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/state/bloc/edit_watchlist_bloc.dart';

class EditWatchListScreenContainer extends StatelessWidget {
  const EditWatchListScreenContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        RepositoryProvider(create: (context) => EditWatchlistApiDatasource()),
        RepositoryProvider(
          create: (context) => EditWatchlistRepositoryImpl(
            datasource: context.read<EditWatchlistApiDatasource>(),
          ),
        ),
        BlocProvider(
          create: (context) => EditWatchlistBloc(
            repository: context.read<EditWatchlistRepositoryImpl>(),
          ),
        ),
      ],
      child: const EditWatchlistScreen(),
    );
  }
}
