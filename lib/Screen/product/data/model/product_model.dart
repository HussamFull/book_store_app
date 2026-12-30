class ProductModel {
  final String id;
  final String title;
  final String description;
  final String imageCover;
  final List<String> images;
  final num price;
  final String categoryId;
  final String categoryName;
  final List<String> subCategoryIds;// 6 7 8
  final double ratingsAverage;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageCover,
    required this.images,
    required this.price,
    required this.categoryId,
    required this.categoryName,
    required this.subCategoryIds,
    required this.ratingsAverage,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawImages = json['images'];
    final parsedImages = rawImages is List
        ? rawImages.map((e) => e.toString()).toList()
        : <String>[];

    final cover = (json['imageCover']?.toString().isNotEmpty == true)
        ? json['imageCover'].toString()
        : (parsedImages.isNotEmpty ? parsedImages.first : '');

    final categoryObj = json['category'];
    final catId = categoryObj is Map
        ? (categoryObj['_id']?.toString() ?? categoryObj['id']?.toString() ?? '')
        : (categoryObj?.toString() ?? '');
    final catName = (categoryObj is Map && categoryObj['name'] != null)
        ? categoryObj['name'].toString()
        : '';

    final rawSub = json['subcategory'];
    final subIds = <String>[];
    if (rawSub is List) {
      for (final item in rawSub) {
        if (item is Map) {
          final sId = item['_id']?.toString() ?? item['id']?.toString();
          if (sId != null && sId.isNotEmpty) subIds.add(sId);
        } else if (item != null) {
          subIds.add(item.toString());
        }
      }
    }

    return ProductModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Untitled Product',
      description: json['description']?.toString() ?? '',
      imageCover: cover,
      images: parsedImages.isNotEmpty
          ? parsedImages
          : (cover.isNotEmpty ? [cover] : []),
      price: (json['price'] is num)
          ? json['price'] as num
          : num.tryParse(json['price']?.toString() ?? '0') ?? 0,
      categoryId: catId,
      categoryName: catName,
      subCategoryIds: subIds,
      ratingsAverage: (json['ratingsAverage'] is num)
          ? (json['ratingsAverage'] as num).toDouble()
          : double.tryParse(json['ratingsAverage']?.toString() ?? '0') ?? 0.0,
    );
  }
}