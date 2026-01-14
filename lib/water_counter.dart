import 'package:flutter/material.dart';

class WaterCounter extends StatefulWidget {
  const WaterCounter({Key? key}) : super(key: key);

  @override
  _WaterCounterState createState() => _WaterCounterState();
}

class _WaterCounterState extends State<WaterCounter> {
  double _totalWater = 0.0;
  double _dailyGoal = 2000.0; // Default goal in ml
  String _userName = '';
  final TextEditingController _goalController = TextEditingController();

  void _addWater(double amount) {
    setState(() {
      _totalWater += amount;
    });
  }

  void _removeWater(double amount) {
    setState(() {
      _totalWater = (_totalWater - amount).clamp(0.0, double.infinity);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TextField(
            decoration: const InputDecoration(labelText: 'Digite seu nome'),
            onChanged: (value) {
              setState(() {
                _userName = value;
              });
            },
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _goalController,
            decoration: const InputDecoration(
              labelText: 'Defina sua meta diária (ml)',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          Text(
            '$_userName, você consumiu: ${_totalWater.toStringAsFixed(1)} ml de água',
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 20),
          Text(
            'Sua meta diária é: ${_dailyGoal.toStringAsFixed(1)} ml',
            style: const TextStyle(fontSize: 20),
          ),
          Slider(
            value: _dailyGoal,
            min: 1000,
            max: 5000,
            divisions: 40,
            label: _dailyGoal.round().toString(),
            onChanged: (double value) {
              setState(() {
                _dailyGoal = value;
              });
            },
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              ElevatedButton(
                onPressed: () => _removeWater(250),
                child: const Text('-250 ml'),
              ),
              ElevatedButton(
                onPressed: () => _addWater(500),
                child: const Text('+500 ml'),
              ),
              ElevatedButton(
                onPressed: () => _addWater(1000),
                child: const Text('+1 L'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Adicione manualmente (ml)',
            ),
            keyboardType: TextInputType.number,
            onSubmitted: (value) {
              _addWater(double.tryParse(value) ?? 0);
            },
          ),
        ],
      ),
    );
  }
}
