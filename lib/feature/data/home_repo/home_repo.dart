import 'package:appquoran/core/utile/failure.dart';

import 'package:appquoran/feature/data/models/model_json/model_json.dart';
import 'package:appquoran/feature/presentation/views/views_model/card_model.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, ModelJson>> getcard();
}
