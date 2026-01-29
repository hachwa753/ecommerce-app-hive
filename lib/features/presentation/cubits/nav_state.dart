// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class NavState extends Equatable {
  final int selectedIndex;

  const NavState({this.selectedIndex = 0});

  @override
  List<Object?> get props => [selectedIndex];

  NavState copyWith({int? selectedIndex}) {
    return NavState(selectedIndex: selectedIndex ?? this.selectedIndex);
  }
}
