class ApiConstants {
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/products/categories';
  static String categoryProductsEndpoint(String category) => '/products/category/$category';
  static String singleProductEndpoint(int id) => '/products/$id';
  static const String loginEndpoint = '/auth/login';
  static const String usersEndpoint = '/users';
  static const String cartsEndpoint = '/carts';
}
