import 'package:equatable/equatable.dart';

import 'direction.dart';
import 'distance.dart';

class Qibla extends Equatable {
  final Direction? direction;
  final Distance? distance;

  const Qibla({this.direction, this.distance});

  factory Qibla.fromJson(Map<String, dynamic> json) => Qibla(
    direction: json['direction'] == null
        ? null
        : Direction.fromJson(json['direction'] as Map<String, dynamic>),
    distance: json['distance'] == null
        ? null
        : Distance.fromJson(json['distance'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'direction': direction?.toJson(),
    'distance': distance?.toJson(),
  };

  @override
  List<Object?> get props => [direction, distance];
}
