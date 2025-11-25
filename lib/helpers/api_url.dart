// File: helpers/api_url.dart

class ApiUrl {
  // Base URL dari API
  static const String baseUrl = 'http://10.0.2.2/toko-api/public';

  // Endpoint untuk registrasi dan login
  static const String registrasi = '$baseUrl/registrasi';
  static const String login = '$baseUrl/login';

  // Endpoint untuk produk
  static const String listProduk = '$baseUrl/produk';
  static const String createProduk = '$baseUrl/produk';

  // Endpoint untuk update produk (dynamic berdasarkan id)
  static String updateProduk(int id) => '$baseUrl/produk/$id/update';

  // Endpoint untuk menampilkan detail produk berdasarkan id
  static String showProduk(int id) => '$baseUrl/produk/$id';

  // Endpoint untuk menghapus produk berdasarkan id
  static String deleteProduk(int id) => '$baseUrl/produk/$id';
}
