
// Cubit States
abstract class LeaderboardState {}

class LeaderboardLoadingaa extends LeaderboardState {}

class LeaderboardLoaded extends LeaderboardState {
  final dynamic query1Data;
  final dynamic query2Data;

  LeaderboardLoaded(this.query1Data, this.query2Data);
}

class DataError extends LeaderboardState {
  final String message;

  DataError(this.message);
}