import 'package:api_prices/network/dio_helper.dart';
import 'package:api_prices/cubit/cubit.dart' show MainCubit;
import 'package:api_prices/cubit/states.dart' show States;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ignore: must_be_immutable
class MainScreen extends StatelessWidget {
  // ignore: use_super_parameters
  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              MainCubit()
                ..getGoldPrice()
                ..getSilverPrice(),
      child: BlocConsumer<MainCubit, States>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            bottomNavigationBar: MainCubit.get(context).failed
                ? SafeArea(child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      DioHelper.configured
                          ? 'Price feed unavailable. Check the connection.'
                          : 'Connect a price feed with METALS_API_BASE.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white),
                    )))
                : null,
            backgroundColor: Colors.grey[800],
            appBar: AppBar(
              backgroundColor: Colors.black,
              title: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'TODAY',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),

                    Text(
                      ' PRICE',
                      style: TextStyle(
                        color: Colors.orangeAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            body: Container(
              padding: const EdgeInsets.only(
                top: 50,
                right: 8,
                left: 8,
                bottom: 8,
              ),

              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(10),
              ),
              child: SingleChildScrollView(child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.asset(
                        'asset/gold.png',
                        height: MediaQuery.of(context).size.height / 6,
                        width: MediaQuery.of(context).size.width / 3,
                      ),
                      SizedBox(height: 20),

                      Text(
                        'GOLD',
                        style: TextStyle(
                          color: Colors.orangeAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: (MediaQuery.sizeOf(context).width / 16).clamp(14, 42).toDouble(),
                          shadows: [
                            BoxShadow(
                              color: Colors.yellow[300]!,
                              blurRadius: 5,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '${MainCubit.get(context).goldI ?? '—'} 💲',
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: (MediaQuery.sizeOf(context).width / 21).clamp(12, 32).toDouble(),
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Image.asset(
                        'asset/silver.png',
                        height: MediaQuery.of(context).size.height / 6,
                        width: MediaQuery.of(context).size.width / 2.5,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'SILVER',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: (MediaQuery.sizeOf(context).width / 16).clamp(14, 42).toDouble(),
                          shadows: [
                            BoxShadow(
                              color: Colors.grey[300]!,
                              blurRadius: 5,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '  ${MainCubit.get(context).silverI ?? '—'} 💲',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: (MediaQuery.sizeOf(context).width / 21).clamp(12, 32).toDouble(),
                        ),
                      ),
                    ],
                  ),
                ],
              )),
            ),
          );
        },
      ),
    );
  }
}
