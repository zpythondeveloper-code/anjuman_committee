import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class Summary extends HookWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    ValueNotifier<int> input = ValueNotifier(1);
    TextEditingController textController = TextEditingController();

    List<int> getFibonacciSeries(int n) {
      List<int> series = [0, 1];
      for (int i = 2; i < n; i++) {
        series.add(series[i - 1] + series[i - 2]);
      }
      return n <= 1 ? [0] : series.sublist(0, n);
    }

    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 20),
          Center(
            child: Text(
              'Print Fibonacci Series',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          SizedBox(height: 20),

          // ---------------- TEXT FIELD ----------------
          Padding(
            padding: EdgeInsets.only(left: 10, right: 10),
            child: TextField(
              controller: textController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter a number",
              ),
              onChanged: (value) {
                /// SAFELY parse user input
                final parsed = int.tryParse(value);

                if (parsed != null && parsed > 0) {
                  input.value = parsed;
                }
              },
            ),
          ),
          SizedBox(height: 20),

          /// DISPLAY FIBONACCI SERIES
          ValueListenableBuilder(
            valueListenable: input,
            builder: (context, value, child) {
              final series = getFibonacciSeries(value);
              return Text(
                "Fibonacci Series ($value):\n$series",
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              );
            },
          ),

          const SizedBox(height: 20),

          /// SLIDER
          ValueListenableBuilder(
            valueListenable: input,
            builder: (context, value, child) {
              return Slider(
                value: value.toDouble(),
                min: 1,
                max:
                    textController.text.isNotEmpty
                        ? double.parse(textController.text)
                        : 15,
                onChanged: (v) => input.value = v.toInt(),
              );
            },
          ),
        ],
      ),
    );
  }

  // ---------------- FIBONACCI FUNCTION ----------------
  List<int> generateFibonacci(int n) {
    if (n <= 0) return [];
    if (n == 1) return [0];
    if (n == 2) return [0, 1];

    List<int> list = [0, 1];
    for (int i = 2; i < n; i++) {
      list.add(list[i - 1] + list[i - 2]);
    }
    return list;
  }
}
