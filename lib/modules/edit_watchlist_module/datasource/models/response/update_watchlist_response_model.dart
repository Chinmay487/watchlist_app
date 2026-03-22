class UpdateWatchlistResponseModel {

String? name;

UpdateWatchlistResponseModel({this.name});


UpdateWatchlistResponseModel.fromJson({Map<String,dynamic>? json}){
  name = json?["name"];
}



}