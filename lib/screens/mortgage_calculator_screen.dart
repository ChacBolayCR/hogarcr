import 'dart:math';

import 'package:flutter/material.dart';

import '../widgets/formatters.dart';

class MortgageCalculatorScreen extends StatefulWidget {
  const MortgageCalculatorScreen({required this.initialPrice, super.key});

  final int initialPrice;

  @override
  State<MortgageCalculatorScreen> createState() =>
      _MortgageCalculatorScreenState();
}

class _MortgageCalculatorScreenState extends State<MortgageCalculatorScreen> {
  late double price = widget.initialPrice.toDouble();
  double downPaymentPercent = 15;
  double years = 25;
  double annualRate = 8.5;

  @override
  Widget build(BuildContext context) {
    final downPayment = price * downPaymentPercent / 100;
    final financed = price - downPayment;
    final monthlyRate = annualRate / 100 / 12;
    final months = years * 12;
    final payment = monthlyRate == 0
        ? financed / months
        : financed *
              monthlyRate *
              pow(1 + monthlyRate, months) /
              (pow(1 + monthlyRate, months) - 1);

    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora hipotecaria')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _SliderField(
            label: 'Precio de propiedad',
            value: price,
            min: 20000000,
            max: 250000000,
            divisions: 46,
            display: formatCrc(price.round()),
            onChanged: (value) => setState(() => price = value),
          ),
          _SliderField(
            label: 'Prima',
            value: downPaymentPercent,
            min: 5,
            max: 40,
            divisions: 35,
            display:
                '${downPaymentPercent.round()}% (${formatCrc(downPayment.round())})',
            onChanged: (value) => setState(() => downPaymentPercent = value),
          ),
          _SliderField(
            label: 'Plazo en años',
            value: years,
            min: 5,
            max: 30,
            divisions: 25,
            display: '${years.round()} años',
            onChanged: (value) => setState(() => years = value),
          ),
          _SliderField(
            label: 'Tasa anual',
            value: annualRate,
            min: 5,
            max: 14,
            divisions: 18,
            display: '${annualRate.toStringAsFixed(1)}%',
            onChanged: (value) => setState(() => annualRate = value),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Resultado',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                  ),
                  const SizedBox(height: 12),
                  Text('Monto financiado: ${formatCrc(financed.round())}'),
                  const SizedBox(height: 8),
                  Text(
                    'Cuota estimada mensual: ${formatCrc(payment.round())}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Esta simulación es aproximada y puede variar según el banco',
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Preanálisis bancario solicitado en el demo',
                        ),
                      ),
                    ),
                    icon: const Icon(Icons.account_balance_outlined),
                    label: const Text('Solicitar preanálisis bancario'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SliderField extends StatelessWidget {
  const _SliderField({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.display,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String display;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
            Text(display, style: Theme.of(context).textTheme.titleMedium),
            Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
