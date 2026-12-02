import 'package:material_ui/material_ui.dart';
import 'textfield.dart';
import 'trip.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _controllerDistance=TextEditingController();
  final TextEditingController _controllerConsumption=TextEditingController();
  final TextEditingController _controllerPrice=TextEditingController();
  final TextEditingController _controllerPassengers=TextEditingController();
  String _result = '';

  void calculate() {
    setState(() {
      try {
        double distance=double.parse(_controllerDistance.text);
        double consumption=double.parse(_controllerConsumption.text);
        double price=double.parse(_controllerPrice.text);
        int passengers=int.parse(_controllerPassengers.text);
        Trip trip=Trip(distance, consumption, price, passengers);
        _result=trip.toString();
      } catch (e) {
        _result='values should be numbers greater than zero';
      }
    });
  }

  @override
  void dispose() {
    _controllerDistance.dispose();
    _controllerConsumption.dispose();
    _controllerPrice.dispose();
    _controllerPassengers.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fuel Cost Planner'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20.0),
              MyTextField(controller: _controllerDistance, hint: 'distance(km)'),
              const SizedBox(height: 20.0),
              MyTextField(controller: _controllerConsumption, hint: 'consumption(L/100km)'),
              const SizedBox(height: 20.0),
              MyTextField(controller: _controllerPrice, hint: 'fuel price/liter'),
              const SizedBox(height: 20.0),
              MyTextField(controller: _controllerPassengers, hint: 'nb passengers'),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: calculate,
                child: const Text('Calculate', style: TextStyle(fontSize: 24.0)),
              ),
              const SizedBox(height: 20.0),
              Text(_result, style: const TextStyle(fontSize: 20.0)),
            ],
          ),
        ),
      ),
    );
  }
}