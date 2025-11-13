import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String _display = '';
  double? _operand1;
  String? _operator;
  String _output = '0';

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _display = '';
        _operand1 = null;
        _operator = null;
        _output = '0';
      } else if (buttonText == '+' || buttonText == '−' || buttonText == '×' || buttonText == '÷') {
        if (_display.isNotEmpty) {
          _operand1 = double.parse(_display);
          _operator = buttonText;
          _display = '';
        }
      } else if (buttonText == 'x²') {
        if (_display.isNotEmpty) {
          double num = double.parse(_display);
          _output = (num * num).toString();
          _display = _output;
        }
      } else if (buttonText == '√') {
        if (_display.isNotEmpty) {
          double num = double.parse(_display);
          _output = sqrt(num).toString();
          _display = _output;
        }
      } else if (buttonText == '=') {
        if (_operand1 != null && _operator != null && _display.isNotEmpty) {
          double _operand2 = double.parse(_display);
          double result = 0;
          if (_operator == '+') {
            result = _operand1! + _operand2;
          } else if (_operator == '−') {
            result = _operand1! - _operand2;
          } else if (_operator == '×') {
            result = _operand1! * _operand2;
          } else if (_operator == '÷') {
            result = _operand1! / _operand2;
          }
          _output = result.toStringAsFixed(result.truncateToDouble() == result ? 0 : 2);
          _operand1 = null;
          _operator = null;
          _display = _output;
        }
      } else {
        _display += buttonText;
        _output = _display;
      }
    });
  }

  Widget _buildButton(String buttonText, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20.0),
            shape: const CircleBorder(),
            backgroundColor: color ?? Colors.grey.shade800,
            foregroundColor: textColor ?? Colors.white,
            elevation: 5,
          ),
          onPressed: () => _buttonPressed(buttonText),
          child: Text(buttonText, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Kalkulator', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.purple.shade900,
        elevation: 0,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 20.0),
              child: Text(
                _output,
                style: GoogleFonts.poppins(fontSize: 60.0, fontWeight: FontWeight.bold, color: Colors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const Divider(color: Colors.purple, thickness: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(children: <Widget>[
                  _buildButton('C', color: Colors.purple.shade300, textColor: Colors.black),
                  _buildButton('x²', color: Colors.purple.shade300, textColor: Colors.black),
                  _buildButton('√', color: Colors.purple.shade300, textColor: Colors.black),
                  _buildButton('÷', color: Colors.purple.shade600, textColor: Colors.white),
                ]),
                Row(children: <Widget>[
                  _buildButton('7'), _buildButton('8'), _buildButton('9'),
                  _buildButton('×', color: Colors.purple.shade600, textColor: Colors.white),
                ]),
                Row(children: <Widget>[
                  _buildButton('4'), _buildButton('5'), _buildButton('6'),
                  _buildButton('−', color: Colors.purple.shade600, textColor: Colors.white),
                ]),
                Row(children: <Widget>[
                  _buildButton('1'), _buildButton('2'), _buildButton('3'),
                  _buildButton('+', color: Colors.purple.shade600, textColor: Colors.white),
                ]),
                Row(children: <Widget>[
                  _buildButton('0', color: Colors.grey.shade800), // Larger button
                  _buildButton('.'),
                  _buildButton('=', color: Colors.purple.shade700, textColor: Colors.white),
                ]),
              ],
            ),
          )
        ],
      ),
    );
  }
}
