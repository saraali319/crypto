import '../model/coin.dart';

abstract class CoinsState{}
class InitialState extends CoinsState{}
class LoadingState extends CoinsState{}
class SuccessState extends CoinsState{
  final List<Coin> coins;

  SuccessState({required this.coins});
}
class ErrorState  extends CoinsState{
  final String error;

  ErrorState({required this.error});
}