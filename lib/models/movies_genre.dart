import 'dart:convert';

import 'package:equatable/equatable.dart';

class MoviesGenre extends Equatable {
  final int id;
  final String name;
  const MoviesGenre({
    required this.id,
    required this.name,
  });

  MoviesGenre copyWith({
    int? id,
    String? name,
  }) {
    return MoviesGenre(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
    };
  }

  factory MoviesGenre.fromMap(Map<String, dynamic> map) {
    return MoviesGenre(
      id: map['id'].toInt() as int,
      name: map['name'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory MoviesGenre.fromJson(String source) =>
      MoviesGenre.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;

  @override
  List<Object> get props => [id, name];
}
