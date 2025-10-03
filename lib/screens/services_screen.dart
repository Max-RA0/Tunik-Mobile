import 'package:flutter/material.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  // 🔹 Datos de ejemplo
  final List<Map<String, dynamic>> servicios = [
    {
      "id": "S01",
      "nombre": "Cambio de aceite",
      "descripcion": "Cambio de aceites y otros fluidos",
      "precio": 100.00,
    },
    {
      "id": "S02",
      "nombre": "Alineación y balanceo",
      "descripcion": "Cambio y reparación de llantas",
      "precio": 50.00,
    },
    {
      "id": "S03",
      "nombre": "Reparación de frenos",
      "descripcion": "Servicios de mantenimiento mecánico",
      "precio": 150.00,
    },
    {
      "id": "S04",
      "nombre": "Reparación de luces",
      "descripcion": "Reparaciones eléctricas del vehículo",
      "precio": 80.00,
    },
    {
      "id": "S05",
      "nombre": "Pintura de puerta",
      "descripcion": "Reparaciones y pintura",
      "precio": 300.00,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: const Text(
          "Servicios",
          style: TextStyle(
            color: Colors.white, // 🔹 Texto en blanco
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/dashboard');
          },
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Lista de Servicios",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: servicios.length,
              itemBuilder: (context, index) {
                final service = servicios[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue[100],
                      child: const Icon(Icons.build, color: Colors.blue),
                    ),
                    title: Text(
                      service["nombre"] ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(service["descripcion"] ?? ""),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("ID: ${service["id"]}"),
                        Text(
                          "\$${service["precio"].toStringAsFixed(2)}",
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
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
