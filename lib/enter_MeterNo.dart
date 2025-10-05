import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// import 'package:luku_app/main.dart';
// import './Providers/meters_providers.dart';
// import 'package:luku_app/main.dart';
// import './meters.dart';

// import './testpg.dart';

dynamic colour = Colors.green;
// dynamic meter = 12345678901;

class EnterMeterNoScreen extends StatelessWidget {
  const EnterMeterNoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Enter Meter Number'),
        centerTitle: true,
        backgroundColor: colour,
        elevation: 0.0,
      ),
      body: const Padding(
        padding: EdgeInsets.fromLTRB(25, 20, 25, 0),
        child: MeterPg(),
      ),
    );
  }
}

class MeterPg extends StatefulWidget {
  const MeterPg({super.key});

  @override
  State<MeterPg> createState() => _MeterPgState();
}

class _MeterPgState extends State<MeterPg> {
  final TextEditingController _meterCtrl = TextEditingController();
  bool _isError = true;

  void _onTextChanged(String newText) {
    if (newText.isEmpty) {
      setState(() {
        _isError = true;
      });
    } else {
      setState(() {
        _isError = false;
      });
    }
  }

  void _showSnackBar(BuildContext context, String newText) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    if (newText.isEmpty) {
      const snackBar = SnackBar(
        content: Center(child: Text('Enter Meter Number')),
        duration: Duration(seconds: 5),

        backgroundColor: Colors.red,
        // shape: StadiumBorder(),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else if (exc == true) {
      const snackBar = SnackBar(
        content: Center(child: Text('Fail to load data')),
        duration: Duration(seconds: 5),

        backgroundColor: Colors.red,
        // shape: StadiumBorder(),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      const snackBar = SnackBar(
        content: Center(child: Text('Invalid Meter Number')),
        duration: Duration(seconds: 5),
        // action: SnackBarAction(
        //     label: 'Close',
        //     onPressed: () =>
        //         ScaffoldMessenger.of(context).hideCurrentSnackBar()),
        backgroundColor: Colors.red,
        // shape: StadiumBorder(),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  String fetchedTariff = ''; // Initialize as empty strings
  String fetchedLocation = ''; // Initialize as empty strings

  bool exc = false;

  Future fetchDataFromAPI(int meter) async {
    try {
      // Handle HTTP error (e.g., response.statusCode)
      final response = await http.get(
        Uri.parse('http://10.0.2.2:5000'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        // Parse JSON response
        final data = json.decode(response.body);
        final tariff = data['tariff'];
        final location = data['LOCATION_REF'];

        setState(() {
          fetchedTariff = tariff;
          fetchedLocation = location;
        });
      } else {
        // Handle error
        // Handle HTTP error (e.g., response.statusCode)
        exc = true;
        throw Exception('Failed to load data');
      }
    } catch (e) {
      // Handle other exceptions (e.g., connection error)
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      // final meterData = Provider.of<Meters>(context);
      // final meters = meterData.meters;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              children: [
                TextField(
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                  keyboardType: TextInputType.number,
                  controller: _meterCtrl,
                  onChanged: _onTextChanged,
                  onSubmitted: _onTextChanged,
                  decoration: InputDecoration(
                    hintText: 'Enter Meter No. Here...',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(
                        color: _isError ? Colors.red : Colors.black,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(
                        color: _isError ? Colors.red : Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30.0,
                ),
                TextButton(
                  onPressed: () async {
                    // for (int i = 0; i < meters.length; i++) {
                    //   // print(meterlst[i].no);
                    //   if (_meterCtrl.value.text == meters[i].no) {
                    //     // enterMain(context);
                    //     Navigator.of(context).push(
                    //       MaterialPageRoute(
                    //         builder: (ctx) => Mainpg(
                    //             meters[i].no,
                    //             meters[i].owner,
                    //             meters[i].phoneNo,
                    //             meters[i].balance,
                    //             meters[i].region),
                    //       ),
                    //     );
                    //     setState(() {
                    //       _isError = false;
                    //     });
                    //     break;
                    //   } else {
                    //     _isError = true;
                    //     print(i);
                    //   }
                    // }
                    final meter = _meterCtrl.text;
                    final response = await fetchDataFromAPI(int.parse(meter));

                    try {
                      // await fetchDataFromAPI(int.parse(meter));
                      setState(() {
                        _isError = false;
                      });
                    } catch (e) {
                      setState(() {
                        _isError = true;
                      });
                      _showSnackBar(context, _meterCtrl.value.text);
                    }
                  },
                  style: TextButton.styleFrom(
                      backgroundColor: colour,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50)),
                  child: const Text(
                    'Enter',
                  ),
                ),
                Text('Username: $fetchedTariff'), // Display fetchedUsername
                Text('Location: $fetchedLocation'),
              ],
            ),
          )
        ],
      );
    });
  }

  @override
  void dispose() {
    _meterCtrl.dispose();
    super.dispose();
  }
}
