import 'package:flutter/material.dart';
import 'package:luku_app/enterAmount.dart';

dynamic colour = Colors.green;

class EnterNo extends StatelessWidget {
  EnterNo({super.key});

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
        child: PhoneNoPg(),
      ),
    );
  }
}

class PhoneNoPg extends StatefulWidget {
  const PhoneNoPg({super.key});

  @override
  State<PhoneNoPg> createState() => _PhoneNoPgState();
}

class _PhoneNoPgState extends State<PhoneNoPg> {
  final TextEditingController _phoneNoCtrl = TextEditingController();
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
          child: Text('Enter Phone Number'),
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
          child: Text('Invalid Phone Number'),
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
        TextField(
          style: const TextStyle(
            color: Colors.white,
          ),
          keyboardType: TextInputType.number,
          controller: _phoneNoCtrl,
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
            if (_phoneNoCtrl.value.text.length == 10) {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (ctx) => EnterAmount()));
              setState(() {
                _isError = false;
              });
            } else {
              _isError = true;
            }
            if (_isError == true) {
              setState(() {
                _isError = true;
              });
              _showSnackBar(context, _phoneNoCtrl.value.text);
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

  @override
  void dispose() {
    _phoneNoCtrl.dispose();
    super.dispose();
  }
}
