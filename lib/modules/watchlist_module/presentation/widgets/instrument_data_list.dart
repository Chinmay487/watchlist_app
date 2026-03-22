import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';

class InstrumentDataList extends StatelessWidget {
  final StockWatchListItemEntity stockData;
  const InstrumentDataList({super.key, required this.stockData});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: stockData.watchlistData?.length ?? 0,
      itemBuilder: (context, index) {
        WatchListItemEntity currentItem = stockData.watchlistData![index];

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