
// Cubit States
abstract class GrupChatState {}

class GrupChatLoadingaa extends GrupChatState {}

class GrupChatLoaded extends GrupChatState {
  final List<dynamic> queryData;
  
  GrupChatLoaded(this.queryData,);
}

class DataError extends GrupChatState {
  final String message;

  DataError(this.message);
}