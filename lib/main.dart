import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

enum AngleUnit { degrees, radians }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Angle Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Angle Converter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  AngleUnit _selectedUnit = AngleUnit.degrees;
  final TextEditingController _controller = TextEditingController();
  String _resultText = '';
  String? _errorText;

  void _submit() {
    setState(() {
      _errorText = null;
      _resultText = '';
    });

    final input = _controller.text.trim();
    if (input.isEmpty) {
      setState(() => _errorText = 'Introduceți o valoare.');
      return;
    }

    final value = double.tryParse(input.replaceAll(',', '.'));
    if (value == null) {
      setState(() => _errorText = 'Valoare invalidă. Folosiți cifre, exemplu: 45 sau 1.5708');
      return;
    }

    double converted;
    String fromUnit;
    String toUnit;

    if (_selectedUnit == AngleUnit.degrees) {
      converted = value * math.pi / 180.0;
      fromUnit = '°';
      toUnit = 'rad';
    } else {
      converted = value * 180.0 / math.pi;
      fromUnit = 'rad';
      toUnit = '°';
    }

    String formattedInput = _formatDouble(value);
    String formattedOutput = _formatDouble(converted);

    setState(() {
      _resultText = '$formattedInput $fromUnit → $formattedOutput $toUnit';
    });
  }

  String _formatDouble(double v) {
    String s = v.toStringAsFixed(6);
    s = s.replaceFirst(RegExp(r'\.?0+$'), '');
    return s;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildRadioOptions() {
    return Column(
      children: [
        RadioListTile<AngleUnit>(
          title: const Text('Degrees'),
          value: AngleUnit.degrees,
          groupValue: _selectedUnit,
          onChanged: (v) => setState(() => _selectedUnit = v!),
        ),
        RadioListTile<AngleUnit>(
          title: const Text('Radians'),
          value: AngleUnit.radians,
          groupValue: _selectedUnit,
          onChanged: (v) => setState(() => _selectedUnit = v!),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildRadioOptions(),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType:
                    const TextInputType.numberWithOptions(decimal: true, signed: true),
                    decoration: InputDecoration(
                      labelText: 'Valoare',
                      hintText: _selectedUnit == AngleUnit.degrees ? 'ex: 45' : 'ex: 0.7854',
                      errorText: _errorText,
                      border: const OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _submit(),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Submit'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Text Result:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                _resultText.isEmpty ? '—' : _resultText,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const Spacer(),
            Text(
              'Hint: dacă folosești virgulă ca separator zecimal, codul o transformă automat în punct.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
