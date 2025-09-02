import 'package:flutter/material.dart';

import '../model/coin.dart';

class CoinItem extends StatelessWidget{
  final Coin coin;

  const CoinItem({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
  return  Padding(
    padding: const EdgeInsets.all(16),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      height: 100,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.network(
coin.image??"https://via.placeholder.com/150",
            width: 44,
            height: 44,
          ),
          const SizedBox(width: 12),


          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:  [
                    Text(
                    coin.name,
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      "\$ ${coin.currentPrice}",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:  [
                    Text(  "${coin.symbol}",
            style: TextStyle(
              color: Colors.grey,

            ),
          ),
                    Row(
                      children: [    Icon(
                        coin.priceChange24h >= 0 ? Icons.trending_up : Icons.trending_down,
                        color: coin.priceChange24h >= 0 ? Colors.green : Colors.red,
                        size: 18,
                      ),
                        SizedBox(width: 5,),
                        Text(
                          "${coin.priceChange24h.abs().toStringAsFixed(2)}%",
                          style: TextStyle(
                            color: coin.priceChange24h >= 0 ? Colors.green : Colors.red,
                            fontWeight: FontWeight.w600,),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  }

}