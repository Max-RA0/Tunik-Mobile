import 'package:flutter/material.dart';

class MarcasScreen extends StatefulWidget {
  const MarcasScreen({super.key});

  @override
  State<MarcasScreen> createState() => _MarcasScreenState();
}

class _MarcasScreenState extends State<MarcasScreen> {
  // 🔹 Datos de ejemplo
  final List<Map<String, dynamic>> marcas = [
    {"id": 1, "nombre": "Ford"},
    {"id": 2, "nombre": "Toyota"},
    {"id": 3, "nombre": "Honda"},
    {"id": 4, "nombre": "Kia"},
    {"id": 5, "nombre": "Chevrolet"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Marcas",
          style: TextStyle(color: Colors.white), // 🔹 Blanco en AppBar
        ),
        backgroundColor: Colors.blue[700],
        automaticallyImplyLeading: true, // 🔙 vuelve al Dashboard
        iconTheme: const IconThemeData(color: Colors.white), // flecha blanca
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Título alineado a la izquierda
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Lista de Marcas",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          // 🔹 Lista de Marcas
          Expanded(
            child: ListView.builder(
              itemCount: marcas.length,
              itemBuilder: (context, index) {
                final m = marcas[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.directions_car,
                        color: Colors.blue,
                      ),
                    ),
                    title: Text(
                      m["nombre"],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("ID: ${m["id"]}"),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Seleccionaste ${m["nombre"]}")),
                      );
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 60), // espacio para el footer
        ],
      ),

      // 🔹 Footer
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/dashboard');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Buscar"),
        ],
      ),
    );
  }
}
