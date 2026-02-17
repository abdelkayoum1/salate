import 'package:equatable/equatable.dart';

import 'noon.dart';
import 'sunrise.dart';
import 'sunset.dart';

class ProhibitedTimes extends Equatable {
  final Sunrise? sunrise;
  final Noon? noon;
  final Sunset? sunset;

  const ProhibitedTimes({this.sunrise, this.noon, this.sunset});

  factory ProhibitedTimes.fromJson(Map<String, dynamic> json) {
    return ProhibitedTimes(
      sunrise: json['sunrise'] == null
          ? null
          : Sunrise.fromJson(json['sunrise'] as Map<String, dynamic>),
      noon: json['noon'] == null
          ? null
          : Noon.fromJson(json['noon'] as Map<String, dynamic>),
      sunset: json['sunset'] == null
          ? null
          : Sunset.fromJson(json['sunset'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'sunrise': sunrise?.toJson(),
    'noon': noon?.toJson(),
    'sunset': sunset?.toJson(),
  };

  @override
  List<Object?> get props => [sunrise, noon, sunset];
}
