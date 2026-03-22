import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/screens/watchlist_screen.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/widgets/instrument_data_list.dart';
import 'package:watch_list_app/modules/watchlist_module/presentation/widgets/watchlist_option_button.dart';
import 'package:watch_list_app/utils/app_routes.dart';

class InstrumentData extends StatefulWidget {
  const InstrumentData({super.key, required this.watchlistData});
  final List<StockWatchListItemEntity> watchlistData;

  @override
  State<InstrumentData> createState() => _InstrumentDataState();
}

class _InstrumentDataState extends State<InstrumentData>
    with SingleTickerProviderStateMixin {
  final TextEditingController searchForInstrumentController =
      TextEditingController();

  late TabController tabController;

  String searchKeyword = "";

  @override
  void initState() {
    super.initState();
    if (widget.watchlistData.length > 1) {
      tabController = TabController(
        length: widget.watchlistData.length,
        vsync: this,
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    if (widget.watchlistData.length > 1) {
      tabController.dispose();
    }
    searchForInstrumentController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(200),
            borderRadius: BorderRadius.circular(15.r),
            boxShadow: [BoxShadow(blurRadius: 5.r, color: Colors.black26)],
          ),
          child: TextField(
            controller: searchForInstrumentController,
            decoration: InputDecoration(
              hint: Row(
                children: [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 5.0.w),
                  Text(
                    "Search for instruments",
                    style: TextStyle(color: Colors.grey, fontSize: 16.sp),
                  ),
                ],
              ),
            ),
            onChanged: (value) {
              setState(() {
                searchKeyword = value;
              });
            },
          ),
        ),
        SizedBox(height: 10.0.h),
        widget.watchlistData.length > 1
            ? TabBar(
                controller: tabController,
                isScrollable: true,
                padding: EdgeInsets.zero,
                indicator: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.black, width: 2.0),
                  ),
                ),
                unselectedLabelColor: Colors.grey,
                labelColor: Colors.black,
                tabs: widget.watchlistData.map((item) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 10.0,horizontal: 0.0),
                    child: Text(
                      item.title ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  );
                }).toList(),
              )
            : widget.watchlistData.length == 1
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    child: Text(
                      widget.watchlistData.first.title ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),
                  Divider(),
                ],
              )
            : Container(),

        SizedBox(height: 10.0.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            WatchilistOptionButton(
              icon: Icon(Icons.tune, size: 25.0),
              label: "Sort By",
              onPressed: () {},
            ),

            WatchilistOptionButton(
              icon: Icon(Icons.edit, size: 25.0),
              label: "Edit",
              onPressed: () {
                int? selectedIndex = widget.watchlistData.length > 1
                    ? tabController.index
                    : widget.watchlistData.length == 1
                    ? 0
                    : null;
                if (selectedIndex != null) {
                  String? watchlistId = widget.watchlistData[selectedIndex].id;
                  String? title = widget.watchlistData[selectedIndex].title;

                  Navigator.of(context).pushNamed(
                    AppRoutes.editWatchListScreen,
                    arguments: {"watchlistId": watchlistId, "title": title},
                  );
                }
              },
            ),
          ],
        ),
        Divider(),
        widget.watchlistData.length > 1
            ? Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: widget.watchlistData.map((
                    StockWatchListItemEntity stockData,
                  ) {
                    return InstrumentDataList(
                      stockData: stockData,
                      searchKeyword: searchKeyword,
                    );
                  }).toList(),
                ),
              )
            : widget.watchlistData.length == 1
            ? Expanded(
                child: InstrumentDataList(
                  stockData: widget.watchlistData.first,
                  searchKeyword: searchKeyword,
                ),
              )
            : Text("NO DATA FOUND"),
      ],
    );
  }
}
