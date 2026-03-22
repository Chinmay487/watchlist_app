import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/domain/entity/edit_watchlist_data_entity.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/state/actions/edit_watchlist_action.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/state/bloc/edit_watchlist_bloc.dart';
import 'package:watch_list_app/modules/edit_watchlist_module/presentation/state/state/edit_watchlist_state.dart';

class EditWatchlistScreen extends StatefulWidget {
  const EditWatchlistScreen({super.key});

  @override
  State<EditWatchlistScreen> createState() => _EditWatchlistScreenState();
}

class _EditWatchlistScreenState extends State<EditWatchlistScreen> {
  final TextEditingController titleController = TextEditingController();
  // bool isFieldEditable = false;
  // List<String> myList = [
  //   "Item 1",
  //   "Item 2",
  //   "Item 3",
  //   "Item 4",
  //   "Item 5",
  //   "Item 1",
  //   "Item 2",
  //   "Item 3",
  //   "Item 4",
  //   "Item 5",
  //   "Item 1",
  //   "Item 2",
  //   "Item 3",
  //   "Item 4",
  //   "Item 5",
  //   "Item 1",
  //   "Item 2",
  //   "Item 3",
  //   "Item 4",
  //   "Item 5",
  // ];

  String? watchlistId;
  String? title;

  @override
  void initState() {
    super.initState();
    // titleController.text = "Watch List 1";

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Map mapData = ModalRoute.of(context)!.settings.arguments as Map;
      watchlistId = mapData["watchlistId"];

      BlocProvider.of<EditWatchlistBloc>(context).add(GetWatchlistDataAction());
      setState(() {
        title = mapData["title"];
        titleController.text = title ?? "";
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Edit ${title ?? ""}"),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: BlocConsumer<EditWatchlistBloc, EditWatchlistState>(
        listener: (BuildContext context, state) {
          if (state is FailureState) {
            Fluttertoast.showToast(msg: state.message);
          }

          if (state is UpdateSuccess) {
            Navigator.of(context).pop();
          }
        },
        buildWhen: (previous, current) {
          return current is SuccessState ||
              current is LoadingState ||
              current is InitialState;
        },

        builder: (context, state) {
          if (state is LoadingState || state is InitialState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is SuccessState) {
            EditStockWatchListItemEntity currentData = state
                .editWatchlistDataEntity
                .watchlistData
                .firstWhere((item) {
                  return item.id == watchlistId;
                });

            List<EditWatchListItemEntity> currentWatchListData =
                state.localWatchListData.isNotEmpty
                ? state.localWatchListData
                : currentData.watchlistData;

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    SizedBox(height: 10.0),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(200),
                        borderRadius: BorderRadius.circular(15.r),
                        boxShadow: [
                          BoxShadow(blurRadius: 5.r, color: Colors.black26),
                        ],
                      ),
                      child: TextField(
                        controller: titleController,
                        style: TextStyle(color: Colors.black, fontSize: 16.sp),
                        decoration: InputDecoration(
                          suffixIcon: Icon(Icons.edit, color: Colors.grey),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Expanded(
                      child: ReorderableListView(
                        shrinkWrap: true,
                        onReorder: (oldIndex, newIndex) {
                          BlocProvider.of<EditWatchlistBloc>(context).add(
                            UpdateLocalDataAction(
                              oldIndex: oldIndex,
                              newIndex:
                                  newIndex > (currentWatchListData.length - 1)
                                  ? currentWatchListData.length - 1
                                  : newIndex,
                              existingList: currentWatchListData,
                            ),
                          );
                        },
                        children: currentWatchListData.map((item) {
                          String itemName = item.entityName ?? "";
                          String id = item.id ?? "";
                          return Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 2,
                                ),
                              ),
                            ),
                            key: Key("${itemName}_$id"),
                            child: ListTile(
                              leading: Icon(Icons.menu),
                              title: Text(itemName),
                              trailing: GestureDetector(
                                onTap: () {
                                  BlocProvider.of<EditWatchlistBloc>(
                                    context,
                                  ).add(
                                    DeleteItemAction(
                                      watchlistId: watchlistId!,
                                      entiryId: id,
                                    ),
                                  );
                                },
                                child: Icon(Icons.delete),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(height: 10.0.h),
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: OutlinedButton(
                        onPressed: () {},
                        child: Text("Edit other watchlist"),
                      ),
                    ),
                    SizedBox(height: 10.0.h),
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: ElevatedButton(
                        onPressed: () {
                          BlocProvider.of<EditWatchlistBloc>(context).add(
                            UpdateWatchListAction(
                              updatedList: state.localWatchListData,
                              updatedTitle: titleController.text.toString(),
                              watchlistId: watchlistId!,
                            ),
                          );
                        },
                        child: Text("Save Watchlist"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return Container();
        },
      ),
    );
  }
}
