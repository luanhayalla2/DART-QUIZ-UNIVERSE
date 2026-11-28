class Validacao {
  /// Returns true if the response is one of 'A', 'B', 'C' or 'D'.
  static bool respostaValida(String? resp) {
    if (resp == null) return false;
    final upper = resp.toUpperCase();
    return ['A', 'B', 'C', 'D'].contains(upper);
  }
}
