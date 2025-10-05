import 'package:flutter/material.dart';
import 'package:luku_app/main.dart';
// import 'package:luku_app/recipt.dart';
import 'package:provider/provider.dart';

import './Providers/meters_providers.dart';
import './Providers/tokens_providers.dart';
// import './recipt.dart';

dynamic colour = Colors.green;

class EnterTokenScreen extends StatelessWidget {
  const EnterTokenScreen({required this.no, super.key});

  final String no;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Enter Token'),
        centerTitle: true,
        backgroundColor: colour,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(25, 20, 25, 0),
        child: TokenPg(no: no),
      ),
    );
  }
}

class TokenPg extends StatefulWidget {
  const TokenPg({super.key, required this.no});

  final String no;

  @override
  State<TokenPg> createState() => _TokenPgState(no: no);
}

class _TokenPgState extends State<TokenPg> {
  final String no;
  _TokenPgState({required this.no});
  final TextEditingController _tokenCtrl = TextEditingController();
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
        content: Center(
          child: Text('Enter Token'),
        ),
        duration: Duration(seconds: 5),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      const snackBar = SnackBar(
        content: Center(child: Text('Invalid Token')),
        duration: Duration(seconds: 5),
        backgroundColor: Colors.red,
        // shape: StadiumBorder(),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      final meterData = Provider.of<Meters>(context);
      final meters = meterData.meters;
      final tokenData = Provider.of<Tokens>(context);
      final tokens = tokenData.tokens;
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
                  controller: _tokenCtrl,
                  onChanged: _onTextChanged,
                  onSubmitted: _onTextChanged,
                  decoration: InputDecoration(
                    hintText: 'Enter Token Here...',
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
                  onPressed: () {
                    print('Entered Token: ${_tokenCtrl.value.text}');
                    for (int i = 0; i < tokens.length; i++) {
                      print('Token from List: ${tokens[i].value}');
                      if (_tokenCtrl.value.text == tokens[i].value) {
                        for (int j = 0; j < meters.length; j++) {
                          if (no == meters[j].no) {
                            meters[j].balance =
                                meters[j].balance + tokens[i].units;

                            // Navigator.of(context).push(
                            //   MaterialPageRoute(
                            //     builder: (ctx) => Recipt(
                            //       no: meters[j].no,
                            //       owner: meters[j].owner,
                            //       phoneNo: meters[j].phoneNo,
                            //       balance: meters[j].balance,
                            //       region: meters[j].region,
                            //       units: tokens[i].units,
                            //     ),
                            //   ),
                            // );

                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: Colors.grey[900],
                                  title: const Text(
                                    'Token Processed',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  content: Text(
                                    '${tokens[i].units} units have been added to your balance.',
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  actions: [
                                    TextButton(
                                        onPressed: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (ctx) => Mainpg(
                                                meters[j].no,
                                                meters[j].owner,
                                                meters[j].phoneNo,
                                                meters[j].balance,
                                                meters[j].region,
                                              ),
                                            ),
                                          );
                                        },
                                        child: Text('Done',
                                            style: TextStyle(color: colour)))
                                  ],
                                );
                              },
                            );

                            setState(() {
                              _isError = false;
                            });
                          }
                        }
                        break;
                      } else {
                        _isError = true;
                        print(i);
                      }
                    }
                    if (_isError == true) {
                      setState(() {
                        _isError = true;
                      });
                      _showSnackBar(context, _tokenCtrl.value.text);
                    }
                  },
                  style: TextButton.styleFrom(
                      backgroundColor: colour,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Enter'),
                )
              ],
            ),
          )
        ],
      );
    });
  }

  @override
  void dispose() {
    _tokenCtrl.dispose();
    super.dispose();
  }
}
