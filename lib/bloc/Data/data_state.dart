
abstract class DataState {}

class DataInitial extends DataState {}
class DataLoading extends DataState {}
class DataLoaded extends DataState {
  final List<dynamic> data;
  DataLoaded(this.data);
}

class DataLoaded1 extends DataState {
  final List<dynamic> query1Data;
  final List<dynamic> query2Data;

  DataLoaded1(this.query1Data,this.query2Data);

 List<Object?> get props => [query1Data, query2Data];
}

class DataLoaded2 extends DataState {
  final List<dynamic> query1Data;
  final List<dynamic> query2Data;
  final List<dynamic> query3Data;
  DataLoaded2(this.query1Data,this.query2Data, this.query3Data);

 
  List<Object?> get props => [query1Data, query2Data];
}

class DataLoadedhome extends DataState {
  final List<dynamic> query1Data;
  final List<dynamic> query2Data;
  final List<dynamic> query3Data;
  final List<dynamic> query4Data;
  DataLoadedhome(this.query1Data,this.query2Data, this.query3Data, this.query4Data);

 
  List<Object?> get props => [query1Data, query2Data,query3Data,query4Data];
}

class DataError extends DataState {
  final String message;
  DataError(this.message);
}
class ChangeState extends DataState {
  final int value;
  ChangeState(this.value);
}