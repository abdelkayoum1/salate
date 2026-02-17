import 'package:appquoran/core/utile/api_service.dart';
import 'package:appquoran/core/utile/failure.dart';
import 'package:appquoran/feature/data/home_repo/home_repo.dart';

import 'package:appquoran/feature/data/models/model_json/model_json.dart';
import 'package:appquoran/feature/presentation/views/views_model/card_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiserver;

  HomeRepoImpl(this.apiserver);

  @override
  Future<Either<Failure, ModelJson>> getcard() async {
    try {
      var resultat = await apiserver.getservice(
        point: '?lat=36.83358&lon=5.76371&method=3&school=1',
      );
      print('${resultat}');
      ModelJson card = ModelJson.fromJson(resultat);

      return Right(card);
    } catch (e) {
      if (e is DioException) {
        return Left(FailureServer(error: e.message));
      }
      return Left(FailureServer(error: e.toString()));
    }
  }
}
