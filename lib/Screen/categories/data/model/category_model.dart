class CategoryModel {
  final String id;
  final String name;
  final String slug;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Category',
      slug: json['slug']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
    );
  }
}

class SubCategoryModel {
  final String id;
  final String name;
  final String slug;
  final String categoryId;

  SubCategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.categoryId,
  });

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) {
    final catField = json['category'];
    final parentId = catField is Map
        ? (catField['_id']?.toString() ?? catField['id']?.toString() ?? '')
        : (catField?.toString() ?? '');

    return SubCategoryModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'SubCategory',
      slug: json['slug']?.toString() ?? '',
      categoryId: parentId,
    );
  }
}