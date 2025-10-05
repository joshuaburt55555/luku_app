import 'package:flutter/material.dart';

dynamic colour = Colors.green;

class Profile extends StatelessWidget {
  // const Mainpg({super.key});

  final String no;
  final String owner;
  final int phoneNo;
  final String region;
  final double balance;

  Profile(this.no, this.owner, this.phoneNo, this.balance, this.region);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: colour,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(25, 20, 25, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.black,
              ),
              // color: Colors.black,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Meter No:',
                    style: TextStyle(
                      color: Colors.grey,
                      letterSpacing: 2.0,
                    ),
                  ),
                  // const SizedBox(
                  //   height: 10.0,
                  // ),
                  Text(
                    no,
                    style: TextStyle(
                        color: colour,
                        letterSpacing: 2.0,
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
            Center(
              child: CircleAvatar(
                // backgroundImage: AssetImage('assets/1f977.png'),
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
                radius: 40.0,
                child: const Icon(
                  Icons.person,
                  size: 65.0,
                ),
              ),
            ),
            const Divider(
              height: 75,
              color: Colors.blueGrey,
            ),
            const Text(
              'NAME',
              style: TextStyle(
                color: Colors.grey,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(
              height: 10.0,
            ),
            Text(
              owner,
              style: TextStyle(
                  color: colour,
                  letterSpacing: 2.0,
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 30.0,
            ),
            const Text(
              'Balance',
              style: TextStyle(
                color: Colors.grey,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(
              height: 10.0,
            ),
            Text(
              balance.toString(),
              style: TextStyle(
                  color: colour,
                  letterSpacing: 2.0,
                  fontSize: 28.0,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 30.0,
            ),
            Row(
              children: [
                const Icon(
                  Icons.location_city,
                  color: Colors.blueGrey,
                ),
                const SizedBox(
                  width: 10.0,
                ),
                Text(
                  region,
                  style: const TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 18.0,
                    letterSpacing: 1.0,
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 30.0,
            ),
            Row(
              children: [
                const Icon(
                  Icons.call,
                  color: Colors.blueGrey,
                ),
                const SizedBox(
                  width: 10.0,
                ),
                Text(
                  '0$phoneNo',
                  style: const TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 18.0,
                    letterSpacing: 1.0,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
