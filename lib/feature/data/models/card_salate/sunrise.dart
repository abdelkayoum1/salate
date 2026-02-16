import 'package:equatable/equatable.dart';

class Sunrise extends Equatable {
	final String? start;
	final String? end;

	const Sunrise({this.start, this.end});

	factory Sunrise.fromJson(Map<String, dynamic> json) => Sunrise(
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
