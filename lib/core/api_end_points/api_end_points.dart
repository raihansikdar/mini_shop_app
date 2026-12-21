class ApiEndPoint {
  ApiEndPoint._();

  static const String _baseUrl = "https://dummyjson.com";


  static String productsUrl = "$_baseUrl/products";
  static String searchUrl = "$_baseUrl/products/search";
  static String productsDetailsUrl({required int id}) => "$_baseUrl/products/$id";

}

