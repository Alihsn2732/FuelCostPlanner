class Trip {
  double _distance=0;
  double _consumption=0;
  double _price=0;
  int _passengers=1;

  Trip(double distance,double consumption,double price,int passengers){

    if (distance<=0 || consumption<=0 || price<= 0|| passengers<=0) {
      throw Exception('values should be more than zero');

    }
    _distance=distance;
    _consumption=consumption;
    _price=price;
    _passengers=passengers;
  }

  double fuelNeeded(){

    return (_distance/100)*_consumption;
  }

  double totalCost(){

    return fuelNeeded()*_price;
  }

  double costPerKm(){

    return totalCost()/_distance;
  }

  double costPerPassenger() {
    return totalCost() / _passengers;
  }

  @override
  String toString() {
    return '''You need ${fuelNeeded()}L,
    Which totally cost you ${totalCost()}, 
    Since the cost/km is ${costPerKm()}, 
    So every passenger should pay ${costPerPassenger()}''';
  }
}