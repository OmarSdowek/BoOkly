

import 'package:bookly/core/network/api_service.dart';
import 'package:bookly/features/home_screen/data/repo/home_repo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getit = GetIt.instance;


SetUpDi(){
  getit.registerSingleton<ApiService>(ApiService(Dio()));
  getit.registerSingleton<HomeRepoImplement>(HomeRepoImplement(getit.get<ApiService>()));
}
