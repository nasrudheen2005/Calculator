// ignore: file_names
import 'package:calculator/const/buttons_Values.dart';
import 'package:flutter/material.dart';

// Assuming Btn.buttonValues is a List<String>
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String number1 = "";
  String operator = "";
  String number2 = "";
  @override
  Widget build(BuildContext context) {
    final screensize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Wrap Output in Expanded to prevent Column overflow
            Expanded(
              child: SingleChildScrollView(
                reverse: true,
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    "$number1$operator$number2".isEmpty
                        ? '0'
                        : "$number1$operator$number2",
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.end,
                  ),
                ),
              ),
            ),

            // 2. Buttons Section
            // Using a Divider or ConstrainedBox helps keep the UI clean
            Wrap(
              children:
                  Btn.buttonValues
                      .map(
                        (values) => SizedBox(
                          width:
                              values == Btn.n0
                                  ? screensize.width / 2
                                  : screensize.width / 4,
                          height:
                              screensize.width / 5, // Square buttons are safer
                          child: buildButtons(values),
                        ),
                      )
                      .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildButtons(String value) {
    bool isZero = value == Btn.n0;
    bool isFunction = [Btn.del, Btn.clr, Btn.per].contains(value);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
      child: Material(
        color: buttonColor(value),
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(isZero ? 60 : 50),
        ),
        child: InkWell(
          onTap: () {
            onBtnTap(value);
          },
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: isZero ? 28 : 24,
                fontWeight: FontWeight.bold,
                color: isFunction ? Colors.black : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onBtnTap(String value) {
    setState(() {
      if (value == Btn.clr) {
        number1 = '';
        operator = '';
        number2 = '';
        return;
      }

      if (value == Btn.del) {
        if (number2.isNotEmpty) {
          number2 = number2.substring(0, number2.length - 1);
          return;
        }
        if (operator.isNotEmpty) {
          operator = '';
          return;
        }
        if (number1.isNotEmpty) {
          number1 = number1.substring(0, number1.length - 1);
        }
        return;
      }

      if (value == Btn.calculate) {
        if (number1.isEmpty || operator.isEmpty || number2.isEmpty) return;
        number1 = _computeResult(number1, operator, number2);
        operator = '';
        number2 = '';
        return;
      }

      if ([Btn.add, Btn.subtract, Btn.multiply, Btn.divide, Btn.per].contains(value)) {
        if (number1.isEmpty) {
          if (value == Btn.subtract) {
            number1 = '-';
          }
          return;
        }

        if (operator.isNotEmpty && number2.isNotEmpty) {
          number1 = _computeResult(number1, operator, number2);
          operator = value;
          number2 = '';
          return;
        }

        operator = value;
        return;
      }

      // Digits and dot
      if (value == Btn.dot) {
        if (operator.isEmpty) {
          if (!number1.contains('.')) {
            number1 = number1.isEmpty ? '0.' : number1 + '.';
          }
        } else {
          if (!number2.contains('.')) {
            number2 = number2.isEmpty ? '0.' : number2 + '.';
          }
        }
        return;
      }

      // Numeric digit
      if (operator.isEmpty) {
        if (number1 == '0') {
          number1 = value;
        } else {
          number1 += value;
        }
        return;
      }

      if (number2 == '0') {
        number2 = value;
      } else {
        number2 += value;
      }
    });
  }

  String _computeResult(String a, String op, String b) {
    double x = double.tryParse(a) ?? 0;
    double y = double.tryParse(b) ?? 0;
    double result;

    switch (op) {
      case Btn.add:
        result = x + y;
        break;
      case Btn.subtract:
        result = x - y;
        break;
      case Btn.multiply:
        result = x * y;
        break;
      case Btn.divide:
        if (y == 0) return 'Error';
        result = x / y;
        break;
      case Btn.per:
        result = x % y;
        break;
      default:
        result = x;
    }

    String text = result.toString();
    if (text.endsWith('.0')) {
      text = text.substring(0, text.length - 2);
    }
    return text;
  }

  Color buttonColor(String value) {
    if ([Btn.del, Btn.clr, Btn.per].contains(value)) {
      return const Color(0xFFE0E0E0); // Apple light gray
    }

    if ([Btn.add, Btn.subtract, Btn.multiply, Btn.divide, Btn.calculate].contains(value)) {
      return const Color(0xFFFF9500); // Apple orange
    }

    return const Color(0xFF333333); // Apple dark buttons
  }
}
