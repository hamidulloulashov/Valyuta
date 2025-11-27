import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valuta/data/repository/valute_repository.dart';
import 'package:valuta/features/managers/valute_bloc.dart';
import 'package:valuta/features/managers/valute_event.dart';
import 'package:valuta/features/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cbu Valyuta Konvertor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => ValuteBloc(
          repository: ValuteRepository(),
        )..add(LoadCurrencies()),
        child: const HomePage(),
      ),
    );
  }
}