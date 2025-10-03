import 'package:flutter/material.dart';

class EvaluacionServiciosScreen extends StatefulWidget {
  const EvaluacionServiciosScreen({super.key});

  @override
  State<EvaluacionServiciosScreen> createState() =>
      _EvaluacionServiciosScreenState();
}

class _EvaluacionServiciosScreenState extends State<EvaluacionServiciosScreen> {
  // 🔹 Datos de ejemplo
  final List<Map<String, dynamic>> evaluaciones = [
    {
      "cedula": "1001001001",
      "id": 1,
      "comentario": "Muy buen servicio",
      "rating": 5,
    },
    {
      "cedula": "1001001002",
      "id": 2,
      "comentario": "Servicio rápido",
      "rating": 4,
    },
    {
      "cedula": "1001001003",
      "id": 3,
      "comentario": "Calidad excelente",
      "rating": 5,
    },
    {
      "cedula": "1001001004",
      "id": 4,
      "comentario": "Precio adecuado",
      "rating": 3,
    },
    {"cedula": "1001001005", "id": 5, "comentario": "Recomendado", "rating": 4},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Evaluacion de Servicios",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[700],
        automaticallyImplyLeading: true, // 🔹 Flecha de retroceso
        iconTheme: const IconThemeData(
          color: Colors.white, // 🔹 Flecha en blanco
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              "Lista de Evaluacion de Servicios",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey, // 🔹 Ahora en blanco
              ),
            ),
          ),

          // 🔹 Lista de evaluaciones
          Expanded(
            child: ListView.builder(
              itemCount: evaluaciones.length,
              itemBuilder: (context, index) {
                final ev = evaluaciones[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.blue,
                        size: 24,
                      ),
                    ),
                    title: Text(
                      "Cédula: ${ev["cedula"]}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Servicio ID: ${ev["id"]}"),
                        Text('"${ev["comentario"]}"'),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        5,
                        (i) => Icon(
                          i < ev["rating"] ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 60),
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
