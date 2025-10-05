import 'package:flutter/material.dart';

dynamic colour = Colors.green;

class EnterAmount extends StatelessWidget {
  EnterAmount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Enter Phone Number'),
        centerTitle: true,
        backgroundColor: colour,
        elevation: 0.0,
      ),
      body: const Padding(
        padding: EdgeInsets.fromLTRB(25, 20, 25, 0),
        child: AmountPg(),
      ),
    );
  }
}

class AmountPg extends StatefulWidget {
  const AmountPg({super.key});

  @override
  State<AmountPg> createState() => _AmountPgState();
}

class _AmountPgState extends State<AmountPg> {
  final TextEditingController _amountCtrl = TextEditingController();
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
          child: Text('Enter Amount'),
        ),
        duration: Duration(seconds: 5),
        backgroundColor: Colors.red,
        elevation: 0.0,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    } else {
      const snackBar = SnackBar(
        content: Center(
          child: Text('Amount should be greater or equal to Tsh'),
        ),
        duration: Duration(seconds: 5),
        backgroundColor: Colors.red,
        elevation: 0.0,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(25),
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
              decoration: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      offset: Offset(20, 0),
                    )
                  ]),
              child: Text(
                'Tsh',
                style: TextStyle(
                  color: colour,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // const SizedBox(
            //   width: 10,
            // ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  // border: Border.all(color: Colors.black, width: 2.5),
                ),
                child: TextField(
                  style: const TextStyle(
                    color: Colors.white,
                    // backgroundColor: Colors.grey[900],
                  ),
                  keyboardType: TextInputType.number,
                  controller: _amountCtrl,
                  onChanged: _onTextChanged,
                  onSubmitted: _onTextChanged,
                  decoration: InputDecoration(
                    hintText: 'Enter Phone Number Here...',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(
                        color: (_isError ? Colors.red : Colors.black),
                        width: 2.5,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(
                        color: (_isError ? Colors.red : Colors.black),
                        width: 2.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 30.0,
        ),
        TextButton(
          onPressed: () {
            if (_amountCtrl.value.text.isEmpty ||
                int.parse(_amountCtrl.value.text) <= 100) {
              setState(() {
                _isError = true;
              });
              _showSnackBar(context, _amountCtrl.value.text);
            } else {
              setState(() {
                _isError = false;
              });
            }
          },
          style: TextButton.styleFrom(
              backgroundColor: colour,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50)),
          child: const Text('Enter'),
        )
      ],
    );
  }
}
