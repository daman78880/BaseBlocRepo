// import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:isar/isar.dart';
// part 'product_list_local.freezed.dart';
part 'product_list_local.g.dart';

@collection
class ProductListLocal {
  Id id = Isar.autoIncrement;

  @Index()
  int? productId;

  String? title;
  String? slug;
  int? price;
  String? description;
  CategoryLocal? category;

  List<String>? images;
  DateTime? creationAt;
  DateTime? updatedAt;
  bool isSelected = false;

  @Index()
  DateTime? lastUpdated;

  ProductListLocal({
    this.id = Isar.autoIncrement,
    this.productId,
    this.title,
    this.slug,
    this.price,
    this.description,
    this.category,
    this.images,
    this.creationAt,
    this.updatedAt,
    this.isSelected = false,
    this.lastUpdated,
  });

  // copyWith
  ProductListLocal copyWith({
    Id? id,
    int? productId,
    String? title,
    String? slug,
    int? price,
    String? description,
    CategoryLocal? category,
    List<String>? images,
    DateTime? creationAt,
    DateTime? updatedAt,
    bool? isSelected,
    DateTime? lastUpdated,
  }) {
    return ProductListLocal(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      title: title ?? this.title,
      slug: slug ?? this.slug,
      price: price ?? this.price,
      description: description ?? this.description,
      category: category ?? this.category,
      images: images ?? this.images,
      creationAt: creationAt ?? this.creationAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isSelected: isSelected ?? this.isSelected,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  // fromJson
  factory ProductListLocal.fromJson(Map<String, dynamic> json) {
    return ProductListLocal(
      id: json['id'] ?? Isar.autoIncrement,
      productId: json['productId'],
      title: json['title'],
      slug: json['slug'],
      price: json['price'],
      description: json['description'],
      category:
          json['category'] != null
              ? CategoryLocal.fromJson(json['category'])
              : null,
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      creationAt:
          json['creationAt'] != null
              ? DateTime.parse(json['creationAt'])
              : null,
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      isSelected: json['isSelected'] ?? false,
      lastUpdated:
          json['lastUpdated'] != null
              ? DateTime.parse(json['lastUpdated'])
              : null,
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'title': title,
      'slug': slug,
      'price': price,
      'description': description,
      'category': category?.toJson(),
      'images': images,
      'creationAt': creationAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isSelected': isSelected,
      'lastUpdated': lastUpdated?.toIso8601String(),
    };
  }
}

@embedded
class CategoryLocal {
  int? id;
  String? name;
  String? slug;
  String? image;
  DateTime? creationAt;
  DateTime? updatedAt;

  CategoryLocal({
    this.id,
    this.name,
    this.slug,
    this.image,
    this.creationAt,
    this.updatedAt,
  });

  // copyWith
  CategoryLocal copyWith({
    int? id,
    String? name,
    String? slug,
    String? image,
    DateTime? creationAt,
    DateTime? updatedAt,
  }) {
    return CategoryLocal(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      image: image ?? this.image,
      creationAt: creationAt ?? this.creationAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // fromJson
  factory CategoryLocal.fromJson(Map<String, dynamic> json) {
    return CategoryLocal(
      id: json['id'],
      name: json['name'],
      slug: json['slug'],
      image: json['image'],
      creationAt:
          json['creationAt'] != null
              ? DateTime.parse(json['creationAt'])
              : null,
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'image': image,
      'creationAt': creationAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}

// // @freezed
// // sealed class ProductListLocal with _$ProductListLocal {
// //   const factory ProductListLocal({
// //     required int? id,
// //     required String? title,
// //     required String? slug,
// //     required int? price,
// //     required String? description,
// //     required Category? category,
// //     required List<String>? images,
// //     required DateTime? creationAt,
// //     required DateTime? updatedAt,
// //     @Default(false) bool isSelected, // UI field, not from API
// //   }) = _ProductListLocal;

// //   factory ProductListLocal.fromJson(Map<String, dynamic> json) =>
// //       _$ProductListLocalFromJson(json);
// // }

// // @freezed
// // sealed class Category with _$Category {
// //   const factory Category({
// //     required int? id,
// //     required String? name,
// //     required String? slug,
// //     required String? image,
// //     required DateTime? creationAt,
// //     required DateTime? updatedAt,
// //   }) = _Category;

// //   factory Category.fromJson(Map<String, dynamic> json) =>
// //       _$CategoryFromJson(json);
// // }

// // class ProductListLocal {
// //   ProductListLocal({
// //     required this.id,
// //     required this.title,
// //     required this.slug,
// //     required this.price,
// //     required this.description,
// //     required this.category,
// //     required this.images,
// //     required this.creationAt,
// //     required this.updatedAt,
// //     this.isSelected = false,
// //   });

// //   final int? id;
// //   final String? title;
// //   final String? slug;
// //   final int? price;
// //   final String? description;
// //   final Category? category;
// //   final List<String> images;
// //   final DateTime? creationAt;
// //   final DateTime? updatedAt;
// //   bool? isSelected;

// //   factory ProductListLocal.fromJson(Map<String, dynamic> json) {
// //     return ProductListLocal(
// //       id: json["id"],
// //       title: json["title"],
// //       slug: json["slug"],
// //       price: json["price"],
// //       description: json["description"],
// //       category:
// //           json["category"] == null ? null : Category.fromJson(json["category"]),
// //       images:
// //           json["images"] == null
// //               ? []
// //               : List<String>.from(json["images"]!.map((x) => x)),
// //       creationAt: DateTime.tryParse(json["creationAt"] ?? ""),
// //       updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
// //     );
// //   }
// // }

// // class Category {
// //   Category({
// //     required this.id,
// //     required this.name,
// //     required this.slug,
// //     required this.image,
// //     required this.creationAt,
// //     required this.updatedAt,
// //   });

// //   final int? id;
// //   final String? name;
// //   final String? slug;
// //   final String? image;
// //   final DateTime? creationAt;
// //   final DateTime? updatedAt;

// //   factory Category.fromJson(Map<String, dynamic> json) {
// //     return Category(
// //       id: json["id"],
// //       name: json["name"],
// //       slug: json["slug"],
// //       image: json["image"],
// //       creationAt: DateTime.tryParse(json["creationAt"] ?? ""),
// //       updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
// //     );
// //   }
// // }
