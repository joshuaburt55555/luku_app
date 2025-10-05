import 'package:flutter/material.dart';
import 'package:luku_app/EnterNo.dart';

dynamic colour = Colors.green;

class Payments extends StatelessWidget {
  const Payments({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Choose Method'),
        centerTitle: true,
        backgroundColor: colour,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(0, 90, 0, 0),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 300,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: ((context) => EnterNo())));
              },
              child: const Image(
                image: AssetImage('./assets/images/TigoPesa-logo-550x153.webp'),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Image(
                image: AssetImage('./assets/images/m-pesa.png'),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Image(
                image: AssetImage('./assets/images/halopesa.png'),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Image(
                image: AssetImage('./assets/images/BHARTIARTL.NS-de86ce43.png'),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Image(
                image: AssetImage('./assets/images/Nmb_logo.jpg'),
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Image(
                image: AssetImage(
                    './assets/images/Logo-crdb-bank-tanzania-clipart-PNG.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
