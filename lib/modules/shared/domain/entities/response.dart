class Response<T> {
  final String message;
  final bool status;
  final T? data;

  const Response({required this.message, required this.status, this.data});
}
