class ApiConstant {
  static const String baseUrl = "https://ecommerce.routemisr.com";

  static const String register = "/api/v1/auth/signup";
  static const String login = "/api/v1/auth/signin";
  static const String forgetPassword = "/api/v1/auth/forgetPasswords";
  static const String verifyResetCode = "/api/v1/auth/verifyResetCode";
  static const String resetPassword = "/api/v1/auth/resetPassword";

  static const String getAllProducts = "/api/v1/products";
  static const String getAllCategories = "/api/v1/categories";
  static const String getAllSubCategories = "/api/v1/subcategories";
  //get specific product
  static String getSpecificCategory(String categoryId)=>"/api/v1/categories/$categoryId";
  static String getSubCategoriesByCatogery(String categoryId)=>"/api/v1/categories/$categoryId/subcategories";


}