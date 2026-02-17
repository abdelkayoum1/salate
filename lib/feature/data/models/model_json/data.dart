import 'package:equatable/equatable.dart';

import 'date.dart';
import 'prohibited_times.dart';
import 'qibla.dart';
import 'times.dart';
import 'timezone.dart';

class Data extends Equatable {
  final Times? times;
  final Date? date;
  final Qibla? qibla;
  final ProhibitedTimes? prohibitedTimes;
  final Timezone? timezone;

  const Data({
    this.times,
    this.date,
    this.qibla,
    this.prohibitedTimes,
    this.timezone,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    times: json['times'] == null
        ? null
        : Times.fromJson(json['times'] as Map<String, dynamic>),
    date: json['date'] == null
        ? null
        : Date.fromJson(json['date'] as Map<String, dynamic>),
    qibla: json['qibla'] == null
        ? null
        : Qibla.fromJson(json['qibla'] as Map<String, dynamic>),
    prohibitedTimes: json['prohibited_times'] == null
        ? null
        : ProhibitedTimes.fromJson(
            json['prohibited_times'] as Map<String, dynamic>,
          ),
    timezone: json['timezone'] == null
        ? null
        : Timezone.fromJson(json['timezone'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'times': times?.toJson(),
    'date': date?.toJson(),
    'qibla': qibla?.toJson(),
    'prohibited_times': prohibitedTimes?.toJson(),
    'timezone': timezone?.toJson(),
  };

  @override
  List<Object?> get props {
    return [times, date, qibla, prohibitedTimes, timezone];
  }
}
