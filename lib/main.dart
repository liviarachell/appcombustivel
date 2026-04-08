import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CombustivelApp(),
    ));

class CombustivelApp extends StatefulWidget {
  @override
  _CombustivelAppState createState() => _CombustivelAppState();
}

class _CombustivelAppState extends State<CombustivelApp> {
  final TextEditingController _etanolController = TextEditingController();
  final TextEditingController _gasolinaController = TextEditingController();

  String _resultado = "";

  // Paleta (tema combustível)
  static const Color corFundo = Color.fromARGB(255, 42, 13, 13);
  static const Color corCard = Color.fromARGB(255, 59, 27, 27);
  static const Color corPrimaria = Color.fromARGB(255, 128, 10, 10);
  static const Color corSecundaria = Color.fromARGB(255, 203, 42, 42);
  static const Color corTexto = Color(0xFFE0FBFC);
  static const Color corTextoCinza = Color.fromARGB(255, 228, 228, 228);
  static const Color corBorda = Color.fromARGB(255, 194, 97, 97);

  void _calcular() {
    final double etanol =
        double.tryParse(_etanolController.text.replaceAll(',', '.')) ?? 0;
    final double gasolina =
        double.tryParse(_gasolinaController.text.replaceAll(',', '.')) ?? 0;

    if (etanol <= 0 || gasolina <= 0) {
      setState(() {
        _resultado = "Preencha valores válidos!";
      });
      return;
    }

    final double proporcao = etanol / gasolina;

    setState(() {
      if (proporcao <= 0.7) {
        _resultado = "Melhor abastecer com ETANOL";
      } else {
        _resultado = "Melhor abastecer com GASOLINA";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundo,
      appBar: AppBar(
        backgroundColor: corCard,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Etanol ou Gasolina ⛽",
          style: TextStyle(
            color: corSecundaria,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 10),

            Image.network(
              "https://static.vecteezy.com/system/resources/thumbnails/051/338/410/small/gas-station-with-fuel-pumps-isolated-on-a-transparent-background-free-png.png",
              height: 260,
            ),

            SizedBox(height: 16),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: corCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: corBorda),
              ),
              child: Text(
                "Descubra qual combustível vale mais a pena!",
                textAlign: TextAlign.center,
                style: TextStyle(color: corTextoCinza),
              ),
            ),

            SizedBox(height: 24),

            _buildCampo(
              controller: _etanolController,
              label: "Preço do Etanol",
              icone: Icons.local_gas_station,
            ),

            SizedBox(height: 16),

            _buildCampo(
              controller: _gasolinaController,
              label: "Preço da Gasolina",
              icone: Icons.attach_money,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: _calcular,
              style: ElevatedButton.styleFrom(
                backgroundColor: corPrimaria,
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "Calcular",
                style: TextStyle(fontSize: 16),
              ),
            ),

            SizedBox(height: 30),

            if (_resultado.isNotEmpty)
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: corCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: corPrimaria),
                ),
                child: Text(
                  _resultado,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: corTexto,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampo({
    required TextEditingController controller,
    required String label,
    required IconData icone,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: TextStyle(color: corTexto),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: corTextoCinza),
        prefixIcon: Icon(icone, color: corPrimaria),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: corBorda),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: corPrimaria, width: 2),
        ),
        filled: true,
        fillColor: corCard,
      ),
    );
  }
}