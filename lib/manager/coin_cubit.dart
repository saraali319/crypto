import '../model/coin.dart';
import '../network/api_service.dart';
import 'coin_state.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
class CoinCubit extends Cubit<CoinsState>{
  ApiService apiService=ApiService();

  CoinCubit():super( InitialState());
  getCoins()async{
    emit(LoadingState());
    try {
      List<Coin>?coin;
      coin=await apiService.getCoins();
      emit( SuccessState( coins: coin));
    } on Exception catch (e) {
      emit(ErrorState(error: e.toString()));
    }


  }

}