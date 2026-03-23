import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';
import 'package:watch_list_app/utils/strings.dart';

class InstrumentDataList extends StatelessWidget {
  final StockWatchListItemEntity stockData;
  final String searchKeyword;
  const InstrumentDataList({
    super.key,
    required this.stockData,
    required this.searchKeyword,
  });

  @override
  Widget build(BuildContext context) {
    if (stockData.watchlistData?.isEmpty ?? true) {
      return Center(child: Text(AppStrings.noDataFound));
    }

    List<WatchListItemEntity> finalListData = stockData.watchlistData ?? [];
    if (searchKeyword.replaceAll(" ", "").isNotEmpty) {
      finalListData =
          stockData.watchlistData?.where((WatchListItemEntity item) {
            return (item.entityName?.toLowerCase().contains(
                      searchKeyword.toLowerCase(),
                    ) ??
                    false) ||
                (item.exchangeName?.toLowerCase().contains(
                      searchKeyword.toLowerCase(),
                    ) ??
                    false);
          }).toList() ??
          [];
    }

    return ListView.separated(
      shrinkWrap: true,
      itemCount: finalListData.length,
      itemBuilder: (context, index) {
        WatchListItemEntity currentItem = finalListData[index];

        double currentPrice = currentItem.currentPrice ?? 0.0;
        double difference = currentItem.difference ?? 0.0;
        double percentage = currentItem.percentage ?? 0.0;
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
                    currentItem.entityName ?? "",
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
                    currentPrice.toStringAsFixed(2),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: difference < 0
                          ? Colors.red
                          : difference > 0
                          ? Colors.green
                          : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5.0.h),
                  Text(
                    "${difference.toStringAsFixed(2)} (${percentage.toStringAsFixed(2)}%)",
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
    );
  }
}
