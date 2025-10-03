import 'package:flutter/material.dart';

class TiposVehiculosScreen extends StatefulWidget {
  const TiposVehiculosScreen({super.key});

  @override
  State<TiposVehiculosScreen> createState() => _TiposVehiculosScreenState();
}

class _TiposVehiculosScreenState extends State<TiposVehiculosScreen> {
  // 🔹 Datos de ejemplo
  final List<Map<String, dynamic>> tiposVehiculo = [
    {"id": 1, "nombre": "Sedán"},
    {"id": 2, "nombre": "SUV"},
    {"id": 3, "nombre": "Camioneta"},
    {"id": 4, "nombre": "Moto"},
    {"id": 5, "nombre": "Pick-up"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tipos de Vehículos",
          style: TextStyle(color: Colors.white), // 🔹 Blanco en el AppBar
        ),
        backgroundColor: Colors.blue[700],
        automaticallyImplyLeading: true, // 🔙 vuelve al Dashboard
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), // 🔹 Arrow back blanco
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Título lista alineado a la izquierda
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Lista de Tipos",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          // 🔹 Lista de Tipos
          Expanded(
            child: ListView.builder(
              itemCount: tiposVehiculo.length,
              itemBuilder: (context, index) {
                final t = tiposVehiculo[index];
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
                      t["nombre"],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("ID: ${t["id"]}"),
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
