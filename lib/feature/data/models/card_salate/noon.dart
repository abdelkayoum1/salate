import 'package:equatable/equatable.dart';

class Noon extends Equatable {
	final String? start;
	final String? end;

	const Noon({this.start, this.end});

	factory Noon.fromJson(Map<String, dynamic> json) => Noon(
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
