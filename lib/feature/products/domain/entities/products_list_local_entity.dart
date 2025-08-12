// import 'package:isar/isar.dart';

// part 'products_list_local_entity.g.dart';

// @collection
// class ProductListLocalEntity {
//   Id id = Isar.autoIncrement;

//   @Index()
//   int? productId;

//   String? title;
//   String? slug;
//   int? price;
//   String? description;
//   CategoryLocal? category;
//   List<String>? images;
//   DateTime? creationAt;
//   DateTime? updatedAt;
//   bool isSelected;
//   @Index()
//   DateTime? lastUpdated;

//   ProductListLocalEntity({
//     this.productId,
//     this.title,
//     this.slug,
//     this.price,
//     this.description,
//     this.category,
//     this.images,
//     this.creationAt,
//     this.updatedAt,
//     this.isSelected = false,
//     this.lastUpdated,
//   });
// }

// @embedded
// class CategoryLocal {
//   int? id;
//   String? name;
//   String? slug;
//   String? image;
//   DateTime? creationAt;
//   DateTime? updatedAt;
// }
