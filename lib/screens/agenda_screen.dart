import 'package:flutter/material.dart';

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  // 🔹 Datos de ejemplo
  final List<Map<String, dynamic>> agenda = [
    {
      "placa": "ABC123",
      "idCotizacion": 1,
      "fecha": "2025-09-01 10:00:00",
      "estado": "Confirmada",
    },
    {
      "placa": "DEF456",
      "idCotizacion": 2,
      "fecha": "2025-09-02 14:00:00",
      "estado": "Pendiente",
    },
    {
      "placa": "GHI789",
      "idCotizacion": 3,
      "fecha": "2025-09-03 09:00:00",
      "estado": "Cancelada",
    },
    {
      "placa": "JKL012",
      "idCotizacion": 4,
      "fecha": "2025-09-04 11:30:00",
      "estado": "Confirmada",
    },
    {
      "placa": "MNO345",
      "idCotizacion": 5,
      "fecha": "2025-09-05 16:00:00",
      "estado": "Pendiente",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        elevation: 3,
        title: const Text(
          "Agenda de Citas",
          style: TextStyle(color: Colors.white), // 🔹 Letras blancas
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), // 🔹 Arrow back blanco
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Lista de Citas", // 🔹 Título del listado
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: agenda.length,
              itemBuilder: (context, index) {
                final cita = agenda[index];
                Color bgColor;
                Color textColor;

                switch (cita["estado"]) {
                  case "Confirmada":
                    bgColor = const Color(0xFFE8F5E9);
                    textColor = const Color(0xFF388E3C);
                    break;
                  case "Pendiente":
                    bgColor = const Color(0xFFFFF3E0);
                    textColor = const Color(0xFFEF6C00);
                    break;
                  case "Cancelada":
                    bgColor = const Color(0xFFFFEBEE);
                    textColor = const Color(0xFFC62828);
                    break;
                  default:
                    bgColor = Colors.grey.shade200;
                    textColor = Colors.black;
                }

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE8F5E9),
                      child: Icon(Icons.event_note, color: Color(0xFF388E3C)),
                    ),
                    title: Text("Placa: ${cita["placa"]}"),
                    subtitle: Text(
                      "ID Cotización: ${cita["idCotizacion"]} · Fecha: ${cita["fecha"]}",
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        cita["estado"],
                        style: TextStyle(
                          color: textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 70), // 🔹 Espacio antes del footer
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
