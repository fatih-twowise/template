enum StateType {
  initial,
  loading,
  success,
  error
  ;

  bool get isLoading => this == loading;
  bool get isError => this == error;
}