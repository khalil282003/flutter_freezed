import 'package:freezed_annotation/freezed_annotation.dart';

part 'products.freezed.dart';
part 'products.g.dart';

@freezed
class Product with _$Product {
  // Freezed requires a 'factory' constructor with the '=' redirect
  const factory Product({
    required String title,
    required double price,
    required List<String> images,
  }) = _Product;

  // This line is needed if you want to use json_serializable
  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}
