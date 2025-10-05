import 'package:flutter/material.dart';
import 'package:luku_app/Providers/tokens_providers.dart';
import 'package:provider/provider.dart';

import 'package:luku_app/enter_Token.dart';
import 'package:luku_app/enter_MeterNo.dart';
import 'package:luku_app/profile.dart';
import './Providers/meters_providers.dart';
import './payments.dart';
// import './meters.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Meters()),
        ChangeNotifierProvider(create: (context) => Tokens()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: EnterMeterNoScreen(),
      ),
    ),
  );
}

dynamic colour = Colors.green;

class Mainpg extends StatelessWidget {
  // const Mainpg({super.key});

  final String no;
  final String owner;
  final int phoneNo;
  final String region;
  final double balance;

  const Mainpg(this.no, this.owner, this.phoneNo, this.balance, this.region,
      {super.key});

  void selectToken(BuildContext ctx) {
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (_) {
          return EnterTokenScreen(no: no);
        },
      ),
    );
  }

  void selectMeter(BuildContext ctx) {
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (_) {
          return const EnterMeterNoScreen();
        },
      ),
    );
  }

  void selectProfile(BuildContext ctx) {
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (_) {
          return Profile(no, owner, phoneNo, balance, region);
        },
      ),
    );
  }

  void selectPayment(BuildContext ctx) {
    Navigator.of(ctx).push(MaterialPageRoute(builder: (_) {
      return const Payments();
    }));
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => Meters(),
      child: Scaffold(
        backgroundColor: Colors.grey[900],
        appBar: AppBar(
          title: const Text('Luku'),
          centerTitle: true,
          backgroundColor: colour,
          elevation: 0.0,
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(25.0, 20.0, 25.0, 0.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () => selectProfile(context),
                    // style: TextButton.styleFrom(),
                    child: CircleAvatar(
                      radius: 15.0,
                      backgroundColor: Colors.grey[800],
                      foregroundColor: Colors.white,
                      child: const Icon(Icons.person),
                    ),
                  ),
                ),
              ),
              const Text(
                'Balance:',
                style: TextStyle(
                  color: Colors.grey,
                  letterSpacing: 2.0,
                ),
              ),
              // const SizedBox(
              //   height: 10.0,
              // ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$balance',
                    style: TextStyle(
                        color: colour,
                        letterSpacing: 2.0,
                        fontSize: 48.0,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'kW/h',
                    style: TextStyle(
                        color: Colors.grey[200],
                        letterSpacing: 2.0,
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
              const Divider(
                height: 75,
                color: Colors.grey,
              ),
              const SizedBox(
                height: 30.0,
              ),
              Expanded(
                child: GridView(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 300,
                    childAspectRatio: 3 / 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 25,
                  ),
                  children: [
                    TextButton(
                        onPressed: () => selectPayment(context),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                        ),
                        child: const SizedBox(
                          child: Column(
                            children: [
                              Icon(
                                Icons.monetization_on_outlined,
                                size: 45.0,
                                color: Colors.white,
                              ),
                              SizedBox(
                                height: 10.0,
                              ),
                              Text(
                                'Make Payment',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    letterSpacing: 2.0),
                              ),
                            ],
                          ),
                        )),
                    TextButton(
                        onPressed: () => selectToken(context),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                        ),
                        child: const SizedBox(
                          child: Column(
                            children: [
                              Icon(
                                Icons.onetwothree_outlined,
                                size: 55.0,
                                color: Colors.white,
                              ),
                              // SizedBox(
                              //   height: 5.0,
                              // ),
                              Text(
                                'Enter Token',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    letterSpacing: 2.0),
                              ),
                            ],
                          ),
                        )),
                    TextButton(
                        onPressed: () => selectMeter(context),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                        ),
                        child: const SizedBox(
                          child: Column(
                            children: [
                              Icon(
                                Icons.charging_station,
                                size: 45.0,
                                color: Colors.white,
                              ),
                              SizedBox(
                                height: 10.0,
                              ),
                              Text(
                                'Enter Meter No',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    letterSpacing: 2.0),
                              ),
                            ],
                          ),
                        )),
                    TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.grey[800],
                        ),
                        child: const SizedBox(
                          child: Column(
                            children: [
                              Icon(
                                Icons.settings,
                                size: 45.0,
                                color: Colors.white,
                              ),
                              SizedBox(
                                height: 10.0,
                              ),
                              Text(
                                'Settings',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    letterSpacing: 2.0),
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
