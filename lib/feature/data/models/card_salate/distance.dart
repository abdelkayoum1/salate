import 'package:equatable/equatable.dart';

class Distance extends Equatable {
	final double? value;
	final String? unit;

	const Distance({this.value, this.unit});

	factory Distance.fromJson(Map<String, dynamic> json) => Distance(
				value: (json['value'] as num?)?.toDouble(),
				unit: json['unit'] as String?,
			);

	Map<String, dynamic> toJson() => {
				'value': value,
				'unit': unit,
			};

	@override
	List<Object?> get props => [value, unit];
}
