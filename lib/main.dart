import 'package:flutter/material.dart';

import 'date_conversion.dart';

void main() {
  runApp(const DateConverter());
}

class DateConverter extends StatelessWidget {
  const DateConverter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Date Converter',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: const ConverterPage(),
    );
  }
}

enum Direction {
  adToBs('AD to BS', 'AD', 'BS'),
  bsToAd('BS to AD', 'BS', 'AD');

  const Direction(this.label, this.from, this.to);

  final String label;
  final String from;
  final String to;
}

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _controller = TextEditingController();
  Direction _direction = Direction.adToBs;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final input = _controller.text.trim();
    final result =
        _direction == Direction.adToBs ? adToBs(input) : bsToAd(input);
    // Wait for a full-length date before reporting an error.
    final showError = input.length >= 10 && result == null;

    return Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        title: const Text('Date Converter'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButton<Direction>(
              value: _direction,
              isExpanded: true,
              items: [
                for (final direction in Direction.values)
                  DropdownMenuItem(
                    value: direction,
                    child: Text(direction.label),
                  ),
              ],
              onChanged: (direction) {
                if (direction == null) return;
                setState(() {
                  _direction = direction;
                  _controller.clear();
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.datetime,
              decoration: InputDecoration(
                labelText: 'Enter ${_direction.from} date',
                hintText: 'YYYY-MM-DD',
                errorText: showError ? 'Enter a valid date' : null,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 32),
            if (result != null)
              Text(
                'Date (${_direction.to}): $result',
                style: const TextStyle(fontSize: 20),
              ),
          ],
        ),
      ),
    );
  }
}
