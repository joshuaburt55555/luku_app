import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import './main.dart';

dynamic colour = Colors.green;

class Recipt extends StatelessWidget {
  const Recipt({
    required this.no,
    required this.owner,
    required this.phoneNo,
    required this.balance,
    required this.region,
    required this.units,
    super.key,
  });

  final String no;
  final String owner;
  final int phoneNo;
  final String region;
  final double balance;
  final double units;

  @override
  Widget build(BuildContext context) {
    DateTime currentDate = DateTime.now();
    String formattedDate = DateFormat('dd MMM, yyyy').format(currentDate);
    String formattedTime = DateFormat('h:mm a').format(currentDate);
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Recipt'),
        centerTitle: true,
        backgroundColor: colour,
        elevation: 0.0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 25, 25, 25),
            child: Container(
              padding: const EdgeInsets.fromLTRB(25, 10, 25, 25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Container(
                  //   padding: const EdgeInsets.all(10),
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(10),
                  //     color: Colors.black,
                  //   ),
                  //   // color: Colors.black,
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       const Text(
                  //         'Meter No:',
                  //         style: TextStyle(
                  //           color: Colors.grey,
                  //           letterSpacing: 2.0,
                  //         ),
                  //       ),
                  //       // const SizedBox(
                  //       //   height: 10.0,
                  //       // ),
                  //       Text(
                  //         no,
                  //         style: TextStyle(
                  //             color: colour,
                  //             letterSpacing: 2.0,
                  //             fontSize: 18.0,
                  //             fontWeight: FontWeight.bold),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // const SizedBox(
                  //   height: 20.0,
                  // ),
                  const Center(
                    child: Image(
                      // image: AssetImage('./assets/images/Tanesco(1).jpg'),
                      image: AssetImage('./assets/images/7.jpg'),
                      width: 100,
                      height: 100,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  const Divider(
                    height: 20,
                    color: Colors.blueGrey,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Date',
                            style: TextStyle(
                              color: Colors.black,
                              letterSpacing: 2.0,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          Text(
                            formattedDate,
                            style: const TextStyle(
                                color: Colors.black,
                                letterSpacing: 2.0,
                                fontSize: 17.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Time',
                            style: TextStyle(
                              color: Colors.black,
                              letterSpacing: 2.0,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          Text(
                            formattedTime,
                            style: const TextStyle(
                                color: Colors.black,
                                letterSpacing: 2.0,
                                fontSize: 17.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  const Text(
                    'Purchared Units',
                    style: TextStyle(
                      color: Colors.black,
                      letterSpacing: 2.0,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                  Text(
                    units.toString(), // Token unit valueeee
                    style: const TextStyle(
                        color: Colors.black,
                        letterSpacing: 2.0,
                        fontSize: 17.0,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  const Text(
                    'For:',
                    style: TextStyle(
                      color: Colors.black,
                      letterSpacing: 2.0,
                      fontSize: 14.0,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 15.0,
                  ),
                  const Text(
                    'Meter No.',
                    style: TextStyle(
                      color: Colors.black,
                      letterSpacing: 2.0,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                  Text(
                    no,
                    style: const TextStyle(
                        color: Colors.black,
                        letterSpacing: 2.0,
                        fontSize: 17.0,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Owner',
                            style: TextStyle(
                              color: Colors.black,
                              letterSpacing: 2.0,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(
                            height: 5.0,
                          ),
                          Text(
                            owner,
                            style: const TextStyle(
                                color: Colors.black,
                                letterSpacing: 2.0,
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const SizedBox(
                            height: 15.0,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Icon(
                                Icons.call,
                                color: Colors.black,
                              ),
                              const SizedBox(
                                width: 10.0,
                              ),
                              Text(
                                '0$phoneNo',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 17.0,
                                  letterSpacing: 1.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                  const Text(
                    'New balance',
                    style: TextStyle(
                      color: Colors.black,
                      letterSpacing: 2.0,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(
                    height: 5.0,
                  ),
                  Text(
                    balance.toString(),
                    style: const TextStyle(
                        color: Colors.black,
                        letterSpacing: 2.0,
                        fontSize: 17.0,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 15.0,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 10, 25, 25),
            child: TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (ctx) =>
                        Mainpg(no, owner, phoneNo, balance, region),
                  ),
                );
              },
              style: TextButton.styleFrom(
                  backgroundColor: colour,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50)),
              child: const Text(
                'Done',
              ),
            ),
          )
        ],
      ),
    );
  }
}
