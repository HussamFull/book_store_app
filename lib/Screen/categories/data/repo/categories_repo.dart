import 'package:book_store_app/Screen/categories/data/model/category_model.dart';
import 'package:book_store_app/Screen/product/data/model/product_model.dart';
import 'package:book_store_app/core/networking/api_constant.dart';
import 'package:book_store_app/core/networking/dio_factory.dart';
import 'package:dio/dio.dart';

import '../../../../core/networking/api_result.dart';

class CategoriesRepo {
  //get all categoris
  static Future<ApiResult<List<CategoryModel>>> getAllCategoris() async {
    try {
      final response = await DioFactory.dio!.get(ApiConstant.getAllCategories);

      final rawList = response.data['data'];

      print('Raw List: $rawList');
      print('Raw List Type: ${rawList.runtimeType}');

      final items = (rawList as List)
          .whereType<Map<String, dynamic>>()
          .map((json) => CategoryModel.fromJson(json))
          .toList();

      print('Categories Count: ${items.length}');

      return ApiResult.success(items);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message'] ??
          e.message ??
          "faild to load categoris";
      return ApiResult.error(msg);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  //get specific category
  static Future<ApiResult<CategoryModel>> getSpecificCategory(
    String categoryId,
  ) async {
    try {
      final response = await DioFactory.dio!.get(
        ApiConstant.getSpecificCategory(categoryId),
      );

      final data = response.data['data'];

      return ApiResult.success(CategoryModel.fromJson(data));
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message'] ??
          e.message ??
          "faild to load categoris";
      return ApiResult.error(msg);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  //get sub categoris by category id
  static Future<ApiResult<List<SubCategoryModel>>> getSubCategoriesByCatogery(
    String categoryId,
  ) async {
    try {
      final response = await DioFactory.dio!.get(
        ApiConstant.getSubCategoriesByCatogery(categoryId),
      );
      final rawList = response.data['data'];

      final allSub = (rawList as List)
          .whereType<Map<String, dynamic>>()
          .map((json) => SubCategoryModel.fromJson(json))
          .toList();
      // Filter subcategories by categoryId
      final filter = allSub.any((s) => s.categoryId == categoryId)
          ? allSub.where((s) => s.categoryId == categoryId).toList()
          : allSub;

      return ApiResult.success(filter);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message'] ??
          e.message ??
          "faild to load categoris";
      return ApiResult.error(msg);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  //get products by category
  static Future<ApiResult<List<ProductModel>>> getProductByCategoris(
    String categoryId,
  ) async {
    try {
      final response = await DioFactory.dio!.get(
        ApiConstant.getAllProducts,
        queryParameters: {'category': categoryId},
      );

      final rawList = response.data['data'];

      final products = (rawList as List)
          .whereType<Map<String, dynamic>>()
          .map((json) => ProductModel.fromJson(json))
          .where((p) => p.categoryId == categoryId)
          .toList();
      return ApiResult.success(products);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message'] ??
          e.message ??
          "faild to load categoris";
      return ApiResult.error(msg);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }

  //get products by sub

  static Future<ApiResult<List<ProductModel>>> getProductBySubCategory(
    String subCategoryId,
  ) async {
    // Fetch all products and filter by subcategory ID
    try {
      final response = await DioFactory.dio!.get(
        ApiConstant.getAllProducts,
        queryParameters: {"subcategory[in]": subCategoryId},
      );

      final rawList = response.data['data'];

      // Parse all products and filter by subcategory ID
      final allProducts = (rawList as List)
          .whereType<Map<String, dynamic>>()
          .map((json) => ProductModel.fromJson(json))
          .toList();
          // Filter products by subcategory ID
      final match = allProducts
          .where((p) => p.subCategoryIds.contains(subCategoryId))
          .toList();
          
      return ApiResult.success(match.isNotEmpty ? match : allProducts);
    } on DioException catch (e) {
      final msg =
          e.response?.data?['message'] ??
          e.message ??
          "faild to load product in sub ";
      return ApiResult.error(msg);
    } catch (e) {
      return ApiResult.error(e.toString());
    }
  }
}
