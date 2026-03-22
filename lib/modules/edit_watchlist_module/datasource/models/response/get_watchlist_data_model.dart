class GetWatchlistDataModel {
  String? name;

  GetWatchlistDataModel({this.name});

  GetWatchlistDataModel.fromJson({Map<String, dynamic>? json}) {
    name = json?["name"];
  }
}
