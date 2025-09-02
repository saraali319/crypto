import 'package:dio/dio.dart';

import '../model/coin.dart';

class ApiService{
Dio dio=Dio();
Future<List<Coin>>getCoins()async{

  var response=await dio.get("https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd");
  List<dynamic> json=response.data;
  List<Coin> coins=[

  ];
  for(var item in json){
    coins.add(Coin.fromJson(item));
  }
  return coins;
}}