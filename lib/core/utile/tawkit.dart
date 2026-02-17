import 'package:appquoran/feature/data/models/model_json/model_json.dart';

DateTime parseTime(String time) {
  final parts = time.split(':');
  final now = DateTime.now();
  print(int.parse(parts[0]));
  print(int.parse(parts[1]));
  return DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
  );
}

Map<String, String> getCurrentPrayer(ModelJson salate) {
  final times = salate.data!.times!;
  DateTime now = DateTime.now();

  DateTime fajr = parseTime(times.fajr!);
  //DateTime sunrise = parseTime(times.sunrise!);
  DateTime dhuhr = parseTime(times.dhuhr!);
  DateTime asr = parseTime(times.asr!);
  DateTime maghrib = parseTime(times.maghrib!);
  DateTime isha = parseTime(times.isha!);

  if (now.isBefore(fajr)) {
    return {"name": "Fajr", "time": times.fajr!};
  } else if (now.isBefore(dhuhr)) {
    return {"name": "Dhuhr", "time": times.dhuhr!};
  } else if (now.isBefore(asr)) {
    return {"name": "Asr", "time": times.asr!};
  } else if (now.isBefore(maghrib)) {
    return {"name": "Maghrib", "time": times.maghrib!};
  } else if (now.isBefore(isha)) {
    return {"name": "Isha", "time": times.isha!};
  } else {
    // بعد العشاء نرجع للفجر
    return {"name": "Fajr", "time": times.fajr!};
  }
}
