import 'dart:io';

class InternetConnectionChecker {
  InternetConnectionChecker._privateConstructor();

  static final InternetConnectionChecker _instance =
      InternetConnectionChecker._privateConstructor();

  factory InternetConnectionChecker() {
    return _instance;
  }

  /**
   * Retourne si l'utilisateur a accès à internet (true) ou non (false)
   */
  Future<bool> hasAccessToInternetConnection() async {
    try {
      /* réalisation d'une requête vers une page web et vérification du
      contenu renvoyé pour vérifier l'accès à internet*/
      final response = await InternetAddress.lookup('www.fast.com');
      return response.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}
