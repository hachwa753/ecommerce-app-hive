import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
part 'product.g.dart';

//Generate Hive adapters
//flutter pub run build_runner build
@HiveType(typeId: 1)
class Product extends Equatable {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String desc;
  @HiveField(3)
  final double price;
  @HiveField(4)
  final String imgUrl;
  @HiveField(5)
  final double dsicount;
  @HiveField(6)
  final String catergory;
  @HiveField(7)
  final bool isSelect;
  const Product({
    required this.id,
    required this.title,
    required this.desc,
    required this.price,
    required this.imgUrl,
    required this.dsicount,
    required this.catergory,
    required this.isSelect,
  });

  Product copyWith({
    String? id,
    String? title,
    String? desc,
    double? price,
    String? imgUrl,
    double? dsicount,
    String? catergory,
    bool? isSelect,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      imgUrl: imgUrl ?? this.imgUrl,
      dsicount: dsicount ?? this.dsicount,
      catergory: catergory ?? this.catergory,
      isSelect: isSelect ?? this.isSelect,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'desc': desc,
      'price': price,
      'imgUrl': imgUrl,
      'dsicount': dsicount,
      'catergory': catergory,
      'isSelect': isSelect,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      title: map['title'] as String,
      desc: map['desc'] as String,
      price: map['price'] as double,
      imgUrl: map['imgUrl'] as String,
      dsicount: map['dsicount'] as double,
      catergory: map['catergory'] as String,
      isSelect: map['isSelect'] as bool,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [
    id,
    title,
    desc,
    price,
    imgUrl,
    dsicount,
    catergory,
    isSelect,
  ];
}
