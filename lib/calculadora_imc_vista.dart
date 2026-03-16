import 'package:flutter/material.dart';

class CalculadoraImcVista extends StatefulWidget {
  const CalculadoraImcVista({super.key});

  @override
  State<CalculadoraImcVista> createState() => _CalculadoraImcVistaState();
}

class _CalculadoraImcVistaState extends State<CalculadoraImcVista> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pesoController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();

  String _resultado = "";
  String _categoria = "";
  Color? _colorCategoria;

  void _calcularIMC() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    double peso = double.parse(_pesoController.text.replaceAll(',', '.'));
    double altura = double.parse(_alturaController.text.replaceAll(',', '.'));

    double imc = peso / (altura * altura);

    String cat = "";
    Color col = Colors.black;

    if (imc < 18.5) {
      cat = "Bajo peso";
      col = Colors.orange;
    } else if (imc >= 18.5 && imc <= 24.9) {
      cat = "Normal";
      col = Colors.green;
    } else if (imc >= 25.0 && imc <= 29.9) {
      cat = "Sobrepeso";
      col = Colors.orangeAccent;
    } else {
      cat = "Obesidad";
      col = Colors.red;
    }

    setState(() {
      _resultado = "Tu IMC es: ${imc.toStringAsFixed(2)}";
      _categoria = cat;
      _colorCategoria = col;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de IMC"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Ingresa tu peso y altura para calcular tu IMC.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              TextFormField(
                controller: _pesoController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Peso en kg (Ej: 70)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Por favor ingresa tu peso';
                  }
                  final numero = double.tryParse(valor.replaceAll(',', '.'));
                  if (numero == null || numero <= 0) {
                    return 'Ingresa un valor numérico positivo';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _alturaController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Altura en metros (Ej: 1.75)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.height),
                ),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Por favor ingresa tu altura';
                  }
                  final numero = double.tryParse(valor.replaceAll(',', '.'));
                  if (numero == null || numero <= 0) {
                    return 'Ingresa un valor numérico positivo';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _calcularIMC,
                  icon: const Icon(Icons.calculate),
                  label: const Text("Calcular IMC"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              if (_resultado.isNotEmpty) ...[
                Text(
                  _resultado,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Categoría: $_categoria",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _colorCategoria,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
