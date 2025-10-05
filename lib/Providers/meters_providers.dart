import 'package:flutter/material.dart';

import '../meters.dart';

class Meters with ChangeNotifier {
  final List<Meter> _meters = [
    Meter(
        no: '33297075754',
        owner: 'Jane Hope',
        phoneNo: 0713243543,
        region: 'Dar es Salaam',
        balance: 350.4),
    Meter(
      no: '50909188920',
      owner: 'Aisha Uhuru',
      phoneNo: 0754686545,
      region: 'Mwanza',
    ),
    Meter(
        no: '67415315870',
        owner: 'Shari House',
        phoneNo: 0643765454,
        region: 'Kilimanjaro',
        balance: 47.2),
    Meter(
        no: '05195215286',
        owner: 'Bahati Zuberi',
        phoneNo: 0776854454,
        region: 'Tanga',
        balance: 12.8),
    Meter(
        no: '11847812276',
        owner: 'Simba Marijani',
        phoneNo: 0675464356,
        region: 'Mbeya',
        balance: 4.9),
  ];

  List<Meter> get meters {
    return [..._meters];
  }
}
