import 'package:flutter/material.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  TextEditingController _tEC = TextEditingController();
  String _currentInput = '0';
  String _result = '';
  final Map<String, String> calculatorButtons = {
    'C': 'clear',
    '0': '0',
    '⌫': 'backspace',
    '7': '7',
    '8': '8',
    '9': '9',
    '4': '4',
    '5': '5',
    '6': '6',
    '1': '1',
    '2': '2',
    '3': '3',
    '+': 'add',
    '=': 'equals',
  };
  void handleInput(String key) {
    print('Tuşa basıldı: $key');
    setState(() {
      if (key == 'C') {
        _currentInput = '0';
        _result = '';
      } else if (key == '⌫') {
        // Silme işlemi
        if (_currentInput.isNotEmpty && _currentInput != '0') {
          _currentInput = _currentInput.substring(0, _currentInput.length - 1);
          if (_currentInput.isEmpty) {
            _currentInput = '0';
          }
        }
        _result = '';
      } else if (key == '=') {
        try {
          List<String> parts = _currentInput.split('+');
          int sum = 0;
          for (var part in parts) {
            part = part.trim();
            if (part.isNotEmpty) {
              sum += int.parse(part);
            }
          }
          _result = sum.toString();
          _currentInput = _result;
        } catch (e) {
          _result = 'HATA';
        }
      } else {
        if (_currentInput == '0' && key != '+' && key != '=') {
          _currentInput = key;
        } else {
          _currentInput += key;
        }
        _result = '';
      }
      _tEC.text = _result.isNotEmpty ? _result : _currentInput;
    });
  }

  int sayac = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hesap Makinesi"),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _tEC,
              readOnly: true,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 32),
            ),
          ),

          SizedBox(height: 40),
          ...() {
            final entries = calculatorButtons.entries.toList();
            List<Widget> rows = [];
            for (int i = 0; i < entries.length; i += 3) {
              List<Widget> rowButtons = [];
              for (int j = i; j < i + 3 && j < entries.length; j++) {
                var entry = entries[j];
                rowButtons.add(
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ElevatedButton(
                        onPressed: () => handleInput(entry.key),
                        child: Text(entry.key, style: TextStyle(fontSize: 24)),
                      ),
                    ),
                  ),
                );
              }
              rows.add(Row(children: rowButtons));
            }
            return rows;
          }(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
