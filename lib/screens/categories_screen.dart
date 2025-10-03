import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  // 🔹 Datos de ejemplo (simulando la tabla CategoriaServicios)
  final List<Map<String, String>> categorias = const [
    {
      "id": "C01",
      "nombre": "Mecánica General",
      "descripcion": "Servicios de mantenimiento mecánico",
    },
    {
      "id": "C02",
      "nombre": "Electricidad",
      "descripcion": "Reparaciones eléctricas del vehículo",
    },
    {
      "id": "C03",
      "nombre": "Carrocería",
      "descripcion": "Reparaciones y pintura",
    },
    {
      "id": "C04",
      "nombre": "Llantas",
      "descripcion": "Cambio y reparación de llantas",
    },
    {
      "id": "C05",
      "nombre": "Aceites y Fluidos",
      "descripcion": "Cambio de aceites y otros fluidos",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 Header
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        title: const Text(
          "Categorías",
          style: TextStyle(
            color: Colors.white, // 🔹 Texto blanco
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/dashboard");
          },
        ),
      ),

      // 🔹 Lista de categorías con título
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Lista de Categorías",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: categorias.length,
              itemBuilder: (context, index) {
                final cat = categorias[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3F2FD),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.category,
                        color: Color(0xFF1976D2),
                      ),
                    ),
                    title: Text(
                      cat["nombre"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(cat["descripcion"]!),
                    trailing: Text("ID: ${cat["id"]}"),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // 🔹 Footer estilo BottomNavigationBar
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
