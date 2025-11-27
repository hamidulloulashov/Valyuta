import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valuta/features/managers/valute_bloc.dart';
import 'package:valuta/features/managers/valute_event.dart';
import 'package:valuta/features/managers/valute_state.dart';
import 'package:valuta/features/widgets/converter_card_widget.dart';
import 'package:valuta/features/widgets/error_widget.dart';
import 'package:valuta/features/widgets/exchange_rate_info_widget.dart';
import 'package:valuta/features/widgets/header_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
              Color(0xFFf093fb),
            ],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<ValuteBloc, ValuteState>(
            builder: (context, state) {
              if (state is CurrencyLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                );
              }

              if (state is CurrencyError) {
                return CurrencyErrorWidget(message: state.message);
              }

              if (state is CurrencyLoaded) {
                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<ValuteBloc>().add(RefreshCurrencies());
                    await Future.delayed(const Duration(seconds: 2));
                  },
                  color: const Color(0xFF764ba2),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                    child: Column(
                      children: [
                        const HeaderWidget(),
                        const SizedBox(height: 28),
                        ConverterCardWidget(state: state),
                        const SizedBox(height: 24),
                        ExchangeRateInfoWidget(state: state),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}