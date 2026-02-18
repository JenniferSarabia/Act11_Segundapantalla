import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SketchScreen(),
    );
  }
}

class SketchScreen extends StatefulWidget {
  const SketchScreen({super.key});

  @override
  State<SketchScreen> createState() => _SketchScreenState();
}

class _SketchScreenState extends State<SketchScreen> {
  // Controladores para obtener el texto de los botones
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 60.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Center(
                child: Column(
                  children: [
                    const Text("II D D A", 
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF1A4789), letterSpacing: 4)),
                    const Text("y flow", 
                      style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic, color: Colors.black54)),
                    const Text("U II D A", 
                      style: TextStyle(fontSize: 45, fontWeight: FontWeight.w900, color: Color(0xFF2E5CB8))),
                  ],
                ),
              ),
              
              const SizedBox(height: 30),
              
              // GANCHO CON SOMBRA Y ESTILO
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2E5CB8),
                        offset: const Offset(0, 6),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(15),
                  child: const Icon(Icons.checkroom_rounded, size: 100, color: Color(0xFF2E5CB8)),
                ),
              ),

              const SizedBox(height: 40),

              // INPUT: CONTRASEÑA
              _buildInputLabel("Contraseña"),
              _buildCustomTextField(_passController, "Introduce tu clave", Colors.grey[300]!),

              const SizedBox(height: 25),

              // INPUT: CONFIRMAR
              _buildInputLabel("Confirmar Contraseña"),
              _buildCustomTextField(_confirmController, "Repite tu clave", Colors.grey[300]!),

              const SizedBox(height: 40),

              // BOTÓN CREAR CON SOMBRA Y ACCIÓN
              Center(
                child: Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF043863),
                        offset: const Offset(0, 6),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      // AQUÍ FUNCIONA EL BOTÓN
                      print("Contraseña: ${_passController.text}");
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("¡Cuenta creada con éxito!")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF043863),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: Color(0xFF1A4789), width: 2),
                      ),
                      elevation: 0, // La sombra la da el Container superior
                    ),
                    child: const Text("CREAR", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 2)),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para las etiquetas
  Widget _buildInputLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, bottom: 8),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Colors.black87)),
    );
  }

  // Widget para los campos de texto reales
  Widget _buildCustomTextField(TextEditingController controller, String hint, Color bgColor) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            offset: const Offset(2, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: true, // Para que la contraseña sea secreta
        decoration: InputDecoration(
          hintText: hint,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
