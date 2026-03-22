class UpdateWatchlistDataRequestModel {
  List<String> updatedSequence;
  String updatedTitle;
  String watchlistId;

  UpdateWatchlistDataRequestModel({
    required this.updatedSequence,
    required this.updatedTitle,
    required this.watchlistId,
  });

  Map<String, dynamic> toJson() {
    return {
      "updatedSequence": updatedSequence,
      "updatedTitle": updatedTitle,
      "watchlistId": watchlistId,
    };
  }
}
