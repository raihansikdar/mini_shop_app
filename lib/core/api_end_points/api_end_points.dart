class ApiEndPoint {
  ApiEndPoint._();

  static const String _baseUrl = "https://dummyjson.com";


  static String productsUrl = "$_baseUrl/products";
  static String searchUrl = "$_baseUrl/products/search";
  static String categoryUrl = "$_baseUrl/products/categories";
  static String productsDetailsUrl({required int id}) => "$_baseUrl/products/$id";
  static String categoryProductUrl({required String slug}) => "$_baseUrl/products/category/${slug}";

}

