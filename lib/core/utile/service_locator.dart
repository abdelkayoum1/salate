import 'package:appquoran/core/utile/api_service.dart';
import 'package:appquoran/feature/data/home_repo/home_repo.dart';
import 'package:appquoran/feature/data/home_repo/home_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getit = GetIt.instance;

void setup() {
  getit.registerSingleton<ApiService>(ApiService(dio: Dio()));
  getit.registerSingleton<HomeRepoImpl>(HomeRepoImpl(getit.get<ApiService>()));
}
