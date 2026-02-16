import 'package:equatable/equatable.dart';

class Sunset extends Equatable {
	final String? start;
	final String? end;

	const Sunset({this.start, this.end});

	factory Sunset.fromJson(Map<String, dynamic> json) => Sunset(
				start: json['start'] as String?,
				end: json['end'] as String?,
			);

	Map<String, dynamic> toJson() => {
				'start': start,
				'end': end,
			};

	@override
	List<Object?> get props => [start, end];
}
