class DeleteItemFromWatchlistRequestModel {
  String watchlistId;
  String entityId;

  DeleteItemFromWatchlistRequestModel({
    required this.entityId,
    required this.watchlistId,
  });

  Map<String, dynamic> toJson() {
    return {"watchlistId": watchlistId, "entityId": entityId};
  }
}
