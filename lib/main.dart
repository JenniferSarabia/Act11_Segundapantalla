import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        // Usamos SingleChildScrollView para evitar el error de "Overflow"
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 60.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // LOGO Y TEXTOS SUPERIORES
                Center(
                  child: Column(
                    children: [
                      const Text("II D D A", 
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1A4789), letterSpacing: 4)),
                      const Text("y flow", 
                        style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
                      const Text("U II D A", 
                        style: TextStyle(fontSize: 45, fontWeight: FontWeight.w900, color: Color(0xFF2E5CB8))),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // GANCHO DE ROPA
                const Center(
                  child: Icon(Icons.checkroom_rounded, size: 100, color: Color(0xFF2E5CB8)),
                ),

                const SizedBox(height: 40),

                // CAMPOS DE TEXTO (Estilo boceto)
                _buildField("Contraseña", Colors.grey[400]!),
                const SizedBox(height: 20),
                _buildField("Confirmar Contraseña", Colors.grey[400]!),
                const SizedBox(height: 30),
                _buildField("Crear", const Color.fromARGB(255, 4, 56, 99), isButton: true),
                
                // Espacio extra al final para que no choque con el borde
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Función para no repetir código y que sea más limpio
  Widget _buildField(String label, Color color, {bool isButton = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 5),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: isButton ? const Color(0xFF1A4789) : Colors.black, width: 2),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}