import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/dashboard_module/presentation/models/watch_list_item.dart';
import 'package:watch_list_app/utils/app_routes.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController searchForInstrumentController =
      TextEditingController();

  late TabController tabController;

  final List<String> tabOptions = [
    "Watchilist 1",
    "Watchilist 2",
    "Watchilist 3",
    "Watchilist 4",
    "Watchilist 5",
    "Watchilist 6",
  ];

  final List<WatchListItem> items = [
    WatchListItem(
      entityName: "NIFTY IT",
      exchangeName: "IDX",
      type: "IDX",
      lastClosingPrice: 22546.15,
      currentPrice: 22491.40,
      tick: 0.05,
      difference: -54.75,
      percentage: -0.24,
    ),
    WatchListItem(
      entityName: "RELIANCE",
      exchangeName: "NSE",
      type: "EQ",
      lastClosingPrice: 1378.50,
      currentPrice: 1374.00,
      tick: 0.05,
      difference: -4.50,
      percentage: -0.33,
    ),
    WatchListItem(
      entityName: "HDFCBANK",
      exchangeName: "NSE",
      type: "EQ",
      lastClosingPrice: 966.00,
      currentPrice: 966.85,
      tick: 0.05,
      difference: 0.85,
      percentage: 0.09,
    ),
    WatchListItem(
      entityName: "ASIANPAINT",
      exchangeName: "NSE",
      type: "EQ",
      lastClosingPrice: 2530.80,
      currentPrice: 2537.40,
      tick: 0.05,
      difference: 6.60,
      percentage: 0.26,
    ),
    WatchListItem(
      entityName: "MRF",
      exchangeName: "BSE",
      type: "EQ",
      lastClosingPrice: 139880.00,
      currentPrice: 139854.30,
      tick: 0.05,
      difference: -25.70,
      percentage: -0.02,
    ),
    WatchListItem(
      entityName: "RELIANCE SEP 1880 CE",
      exchangeName: "NSE",
      type: "CE (Monthly)",
      lastClosingPrice: 0.00,
      currentPrice: 0.05,
      tick: 0.05,
      difference: 0.05,
      percentage: 0.00,
    ),
    WatchListItem(
      entityName: "RELIANCE SEP 1370 PE",
      exchangeName: "NSE",
      type: "PE (Monthly)",
      lastClosingPrice: 12.70,
      currentPrice: 13.80,
      tick: 0.05,
      difference: 1.10,
      percentage: 8.66,
    ),
  ];

  final List<WatchListItem> indexItems = [
    WatchListItem(
      entityName: "NIFTY 50",
      exchangeName: "NSE",
      type: "IDX",
      lastClosingPrice: 22450.00,
      currentPrice: 22510.05,
      tick: 0.05,
      difference: 60.05,
      percentage: 0.27,
    ),
    WatchListItem(
      entityName: "NIFTY IT",
      exchangeName: "NSE",
      type: "IDX",
      lastClosingPrice: 35200.00,
      currentPrice: 35120.10,
      tick: 0.05,
      difference: -79.90,
      percentage: -0.23,
    ),
    WatchListItem(
      entityName: "BANK NIFTY",
      exchangeName: "NSE",
      type: "IDX",
      lastClosingPrice: 47850.00,
      currentPrice: 47910.15,
      tick: 0.05,
      difference: 60.15,
      percentage: 0.13,
    ),
    WatchListItem(
      entityName: "SENSEX",
      exchangeName: "BSE",
      type: "IDX",
      lastClosingPrice: 74200.00,
      currentPrice: 74080.20,
      tick: 0.05,
      difference: -119.80,
      percentage: -0.16,
    ),
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabOptions.length, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
    searchForInstrumentController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.0),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.1,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: indexItems.length,
            scrollDirection: Axis.horizontal,
            separatorBuilder: (BuildContext context, int index) {
              return VerticalDivider();
            },
            itemBuilder: (context, index) {
              WatchListItem currentItem = indexItems[index];
              return Container(
                width: MediaQuery.of(context).size.width * 0.45,
                alignment: Alignment.center,
                margin: EdgeInsets.symmetric(horizontal: 5.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentItem.entityName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text.rich(
                            TextSpan(
                              text:
                                  "${currentItem.currentPrice.toStringAsFixed(2)} ",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                              children: [
                                TextSpan(
                                  text:
                                      "${currentItem.difference.toStringAsFixed(2)} (${currentItem.percentage.toStringAsFixed(2)}%)",
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: currentItem.difference < 0
                                            ? Colors.red
                                            : currentItem.difference > 0
                                            ? Colors.green
                                            : Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(currentItem.exchangeName),
                  ],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20.0),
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
          ),
        ),
        SizedBox(height: 10.0.h),
        TabBar(
          controller: tabController,
          isScrollable: true,
          indicator: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black, width: 2.0)),
          ),
          unselectedLabelColor: Colors.grey,
          labelColor: Colors.black,
          tabs: tabOptions.map((item) {
            return Container(
              padding: EdgeInsets.all(15),
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16.sp),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 10.0.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            WatchilistOptionButton(
              // icon: Icon(Icons.filter_alt_sharp, size: 25.0),
              icon: Icon(Icons.tune, size: 25.0),
              label: "Sort By",
              onPressed: () {},
            ),

            WatchilistOptionButton(
              icon: Icon(Icons.edit, size: 25.0),
              label: "Edit",
              onPressed: () {
                Navigator.of(context).pushNamed(AppRoutes.editWatchListScreen);
              },
            ),
          ],
        ),
        Divider(),
        Expanded(
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: items.length,
            itemBuilder: (context, index) {
              WatchListItem currentItem = items[index];
              return Container(
                margin: EdgeInsets.symmetric(vertical: 5.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentItem.entityName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        SizedBox(height: 5.0.h),
                        Text(
                          "${currentItem.exchangeName} | ${currentItem.type}",
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          currentItem.currentPrice.toStringAsFixed(2),
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: currentItem.difference < 0
                                    ? Colors.red
                                    : currentItem.difference > 0
                                    ? Colors.green
                                    : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        SizedBox(height: 5.0.h),
                        Text(
                          "${currentItem.difference.toStringAsFixed(2)} (${currentItem.percentage.toStringAsFixed(2)}%)",
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return Divider();
            },
          ),
        ),
      ],
    );
  }
}

class WatchilistOptionButton extends StatelessWidget {
  const WatchilistOptionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final VoidCallback onPressed;
  final Icon icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      //  () {
      //   Navigator.of(context).pushNamed(AppRoutes.editWatchListScreen);
      // },
      icon: icon, // Icon(Icons.edit, size: 25.0),
      label: Text(
        label, // "Edit",
        style: TextStyle(fontSize: 16.sp),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xffBDBDBD),
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0.r),
        ),
        foregroundColor: Colors.black,
      ),
    );
  }
}
