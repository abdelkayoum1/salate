import 'package:equatable/equatable.dart';

class Timezone extends Equatable {
  final String? name;
  final String? utcOffset;
  final String? abbreviation;

  const Timezone({this.name, this.utcOffset, this.abbreviation});

  factory Timezone.fromJson(Map<String, dynamic> json) => Timezone(
    name: json['name'] as String?,
    utcOffset: json['utc_offset'] as String?,
    abbreviation: json['abbreviation'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'utc_offset': utcOffset,
    'abbreviation': abbreviation,
  };

  @override
  List<Object?> get props => [name, utcOffset, abbreviation];
}
