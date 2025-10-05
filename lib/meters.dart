class Meter {
  late final String no;
  late final String owner;
  late final int phoneNo;
  late final dynamic region;
  late double balance;

  Meter({
    required this.no,
    required this.owner,
    required this.phoneNo,
    required this.region,
    this.balance = 0,
  });
}
