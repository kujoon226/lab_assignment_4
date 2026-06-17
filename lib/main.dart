import 'dart:math';
import 'package:flutter/material.dart';

void main()
{
  runApp(const MyApp());
}

class Mortgage
{
  double amount = 100000.0;
  int years = 30;
  double rate = 0.035;

  double monthlyPayment()
  {
    double mRate = rate / 12;
    double temp = pow(1 / (1 + mRate), years * 12).toDouble();
    return amount * mRate / (1 - temp);
  }

  double totalPayment()
  {
    return monthlyPayment() * years * 12;
  }
}

class MyApp extends StatelessWidget
{
  const MyApp({super.key});

  @override
  Widget build (BuildContext context)
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget 
{
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> 
{
  Mortgage mortgage = Mortgage();
  bool checked = false;

  String money(double value)
  {
    return '\$${value.toStringAsFixed(2)}';
  }

  void showTerms()
  {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Terms and Conditions'),
          content: const Text('This app is only a mortgage calculator example.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void goToModifyScreen() async 
  {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ModifyScreen(mortgage: mortgage),
      ),
    );

    if (result != null)
    {
      setState(() {
        mortgage = result;
      });
    }
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MortgageV0'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(children: [
              const Expanded(child: Text('Amount')),
              Text(money(mortgage.amount)),
            ]),
            const SizedBox(height: 20),

            Row(children: [
              const Expanded(child: Text('Years')),
              Text('${mortgage.years}'),
            ]),
            const SizedBox(height: 20),

            Row(children: [
              const Expanded(child: Text('Interest Rate')),
              Text('${(mortgage.rate * 100).toStringAsFixed(2)}%'),
            ]),

            const Divider(color: Colors.red, thickness: 3),

            Row(children: [
              const Expanded(child: Text('Monthly Payment')),
              Text(money(mortgage.monthlyPayment())),
            ]),
            const SizedBox(height: 20),

            Row(children: [
              const Expanded(child: Text('Total Payment')),
              Text(money(mortgage.totalPayment())),
            ]),

            CheckboxListTile(
              title: const Text('Terms and Conditions'),
              value: checked,
              onChanged: (value) {
                setState(() {
                  checked = value!;
                });
                showTerms();
              },
            ),

            ElevatedButton(
              onPressed: goToModifyScreen,
              child: const Text('MODIFY DATA'),
            ),
          ],
        ),
      ),
    );
  }
}

class ModifyScreen extends StatefulWidget 
{
  final Mortgage mortgage;
  const ModifyScreen({super.key, required this.mortgage});

  @override
  State<ModifyScreen> createState() => _ModifyScreenState();
}

class _ModifyScreenState extends State<ModifyScreen> {
  final TextEditingController amountController = TextEditingController();

  int years = 30;
  double rate = 0.035;

  @override
  void initState() 
  {
    super.initState();
    amountController.text = widget.mortgage.amount.toStringAsFixed(2);
    years = widget.mortgage.years;
    rate = widget.mortgage.rate;
  }

  void done() 
  {
    Mortgage newMortgage = Mortgage();
    newMortgage.amount = double.parse(amountController.text);
    newMortgage.years = years;
    newMortgage.rate = rate;

    Navigator.pop(context, newMortgage);
  }

  @override
  Widget build(BuildContext context)
  {
    List<double> rates = [];

    for (double i = 2.0; i <= 15.0; i = i + 0.25)
    {
      rates.add(i);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('MortgageV0'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                const Text('Years'),
                Radio<int>(
                  value: 10,
                  groupValue: years,
                  onChanged: (value) {
                    setState(() {
                      years = value!;
                    });
                  },
                ),
                const Text('10'),
                Radio<int>(
                  value: 15,
                  groupValue: years,
                  onChanged: (value) {
                    setState(() {
                      years = value!;
                    });
                  },
                ),
                const Text('15'),
                Radio<int>(
                  value: 30,
                  groupValue: years,
                  onChanged: (value) {
                    setState(() {
                      years = value!;
                    });
                  },
                ),
                const Text('30'),
              ],
            ),

            TextField(
              controller: amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),

            const SizedBox(height: 10),

            Text('Interest Rate: ${(rate * 100).toStringAsFixed(2)}%'),

            Expanded(
              child: ListView(
                children: rates.map((item) {
                  return ListTile(
                    title: Text('${item.toStringAsFixed(2)}%'),
                    onTap: () {
                      setState(() {
                        rate = item / 100;
                      });
                    },
                  );
                }).toList(),
              ),
            ),

            ElevatedButton(
              onPressed: done,
              child: const Text('DONE'),
            ),
          ],
        ),
      ),
    );
  }
}