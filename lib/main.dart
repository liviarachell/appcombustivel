// IMPORT
import 'package:flutter/material.dart';

// ETAPA1 - Esqueleto da tela
// Objetivo: Entender a estrutura de um app de Combustível

void main() => runApp(
      MaterialApp(
        home: CombustivelApp(),
      ),
    ); 

class CombustivelApp extends StatelessWidget {

  String _resultado = "";
  
  void _calcular(){
    // Lógica será implementada depois de td isso
  }

  @override
  Widget build(BuildContext context) {
    // Esqueleto visual da tela - como a tag <html>
    return Scaffold(
      // Local onde ficarão a maioria dos nossos elementos
      appBar: AppBar(
        title: Text("Álcool ou Gasolina"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Aqui é onde estarão os elementos/widgets
            Text(
              "⛽ Abasteça com sabedoria! ⛽", 
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 36),
            
            // Título da seção
            Text(
              "Informe os preços dos combustíveis:", 
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            
            // Entrada de preço do Álcool
            TextField(
              decoration: InputDecoration(
                labelText: "Preço do Etanol:",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),
            
            // Entrada de preço da Gasolina
            TextField(
              decoration: InputDecoration(
                labelText: "Preço da Gasolina:",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 16),

            ElevatedButton(
              onPressed: _calcular,
              child: Text("Verificar melhor opção de preço"),
            ),
            SizedBox(height: 36),
            
            // Espaço para o resultado
            Text(
              _resultado,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}