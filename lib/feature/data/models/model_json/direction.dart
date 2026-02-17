import 'package:equatable/equatable.dart';

class Direction extends Equatable {
  final double? degrees;
  final String? from;
  final bool? clockwise;

  const Direction({this.degrees, this.from, this.clockwise});

  factory Direction.fromJson(Map<String, dynamic> json) => Direction(
    degrees: (json['degrees'] as num?)?.toDouble(),
    from: json['from'] as String?,
    clockwise: json['clockwise'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'degrees': degrees,
    'from': from,
    'clockwise': clockwise,
  };

  @override
  List<Object?> get props => [degrees, from, clockwise];
}
