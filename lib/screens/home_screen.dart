import 'package:crypto_app/widgets/coin_list_view.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crypto App"),
        backgroundColor: Colors.teal,
      ),
      body: CoinListView());}}