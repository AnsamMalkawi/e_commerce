class Gresponse<T> {
  Status status = Status.FRESH;
  String? message;
  T? data;

  Gresponse.fresh() : status = Status.FRESH;
  Gresponse.loading(this.message) : status = Status.LOADING;
  Gresponse.completed(this.data) : status = Status.COMPLETED;
  Gresponse.error(this.message) : status = Status.ERROR;
}

enum Status {
  FRESH,
  LOADING,
  COMPLETED,
  ERROR,
}
