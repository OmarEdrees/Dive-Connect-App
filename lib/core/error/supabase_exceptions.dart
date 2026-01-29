class SupabaseExceptions implements Exception {
  final String errorMessage;

  SupabaseExceptions({required this.errorMessage});
  @override
  String toString() {
    // TODO: implement toString
    return errorMessage;
  }
}
