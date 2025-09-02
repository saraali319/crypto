import 'package:crypto_app/widgets/coin_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager/coin_cubit.dart';
import '../manager/coin_state.dart';

class CoinListView extends StatelessWidget{



  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context)=>CoinCubit()..getCoins(),
      child: BlocBuilder<CoinCubit, CoinsState>(
        builder: (context, state) {
          if (state is SuccessState) {
            final coins = state.coins;
            return ListView.builder(
              itemCount: coins.length,
              itemBuilder: (context, index) {
                return CoinItem(coin: coins[index]);
              },
            );
          } else if (state is ErrorState) {
            return Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: Text("Error loading")),
            );
          } else {
            // Loading or initial
            return Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },

    ));
  }

}