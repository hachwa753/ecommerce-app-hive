import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String catName;

  const Category({required this.id, required this.catName});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'catName': catName};
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(id: map['id'] as String, catName: map['catName'] as String);
  }

  Category copyWith({String? id, String? catName}) {
    return Category(id: id ?? this.id, catName: catName ?? this.catName);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [id, catName];
}
