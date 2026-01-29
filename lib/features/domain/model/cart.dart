// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:ecommerceapp/features/domain/model/product.dart';
import 'package:hive/hive.dart';
part 'cart.g.dart';

//Generate Hive adapters
//flutter pub run build_runner build
@HiveType(typeId: 2)
class Cart extends Equatable {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final Product product;
  @HiveField(2)
  final int quantity;
  @HiveField(3)
  final bool isSelect;

  const Cart({
    required this.id,
    required this.product,
    required this.quantity,
    required this.isSelect,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'product': product.toMap(),
      'quantity': quantity,
      'isSelect': isSelect,
    };
  }

  factory Cart.fromMap(Map<String, dynamic> map) {
    return Cart(
      id: map['id'] as String,
      product: Product.fromMap(map['product'] as Map<String, dynamic>),
      quantity: map['quantity'] as int,
      isSelect: map['isSelect'] as bool,
    );
  }

  @override
  List<Object?> get props => [id, product, quantity, isSelect];

  Cart copyWith({String? id, Product? product, int? quantity, bool? isSelect}) {
    return Cart(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      isSelect: isSelect ?? this.isSelect,
    );
  }
}
