import 'package:flutter/material.dart';
import 'package:watch_list_app/modules/watchlist_module/domain/entity/watch_list_entity.dart';

class IndexDataItem extends StatelessWidget {
  const IndexDataItem({super.key, required this.currentItem});

  final WatchListItemEntity currentItem;

  @override
  Widget build(BuildContext context) {
    double currentPrice = currentItem.currentPrice ?? 0.0;
    double difference = currentItem.difference ?? 0.0;
    double percentage = currentItem.percentage ?? 0.0;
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
                  currentItem.entityName ?? "",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text.rich(
                  TextSpan(
                    text: "${currentPrice.toStringAsFixed(2)} ",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                        text:
                            "${difference.toStringAsFixed(2)} (${percentage.toStringAsFixed(2)}%)",
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: difference < 0
                                  ? Colors.red
                                  : difference > 0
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
          Text(currentItem.exchangeName ?? ""),
        ],
      ),
    );
  }
}
