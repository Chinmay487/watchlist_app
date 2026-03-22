class GetWatchlistDataRequestModel {
  String? name;

  GetWatchlistDataRequestModel({this.name});

  Map<String, dynamic> toJson() {
    return {"name": name};
  }
}
