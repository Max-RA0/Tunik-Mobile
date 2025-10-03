import 'package:flutter/material.dart';

class PedidosScreen extends StatefulWidget {
  const PedidosScreen({super.key});

  @override
  State<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends State<PedidosScreen> {
  final List<Map<String, dynamic>> pedidos = [
    {
      "id": 1,
      "proveedor": "Proveedor A",
      "fecha": "20/10/2025",
      "cedula": "4325678",
      "estado": "Pendiente",
      "productos": [
        {"codigo": "1", "cantidad": "10", "nombre": "Papel de Wrap"},
        {"codigo": "2", "cantidad": "5", "nombre": "Pintura Blanca"},
        {"codigo": "3", "cantidad": "2", "nombre": "Pintura Negra"},
      ],
    },
    {
      "id": 2,
      "proveedor": "Proveedor B",
      "fecha": "20/10/2025",
      "cedula": "4666564",
      "estado": "Completado",
      "productos": [
        {"codigo": "1", "cantidad": "1", "nombre": "Papel de Wrap"},
      ],
    },
  ];

  Color getEstadoColor(String estado) {
    if (estado == "Completado") return const Color(0xFF43A047); // Verde
    if (estado == "Pendiente") return const Color(0xFFFBC02D); // Amarillo
    return Colors.grey;
  }

  Color getEstadoTextColor(String estado) {
    return estado == "Pendiente" ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // 🔹 Header con back arrow (título y flecha en blanco)
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        title: const Text(
          "Pedidos",
          style: TextStyle(
            color: Colors.white, // <-- Título en blanco
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ), // <-- Flecha en blanco
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/dashboard");
          },
        ),
      ),

      // 🔹 Lista de Pedidos
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Lista de Pedidos",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          ...pedidos.map((p) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Proveedor: ${p["proveedor"]}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Cédula: ${p["cedula"]}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    Text(
                      "Fecha: ${p["fecha"]}",
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: getEstadoColor(p["estado"]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        p["estado"],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: getEstadoTextColor(p["estado"]),
                        ),
                      ),
                    ),
                  ],
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    child: Table(
                      border: TableBorder.all(color: Colors.grey.shade300),
                      columnWidths: const {
                        0: FixedColumnWidth(80),
                        1: FixedColumnWidth(80),
                        2: FlexColumnWidth(),
                      },
                      children: [
                        const TableRow(
                          decoration: BoxDecoration(color: Color(0xFFE3F2FD)),
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Código",
                                style: TextStyle(
                                  color: Color(0xFF1976D2),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Cantidad",
                                style: TextStyle(
                                  color: Color(0xFF1976D2),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Producto",
                                style: TextStyle(
                                  color: Color(0xFF1976D2),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        ...p["productos"].map<TableRow>((prod) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(prod["codigo"]),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(prod["cantidad"]),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(prod["nombre"]),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),

      // 🔹 Footer (Bottom Nav)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF1976D2),
        unselectedItemColor: Colors.grey,
        onTap: (i) {
          if (i == 0) {
            Navigator.pushReplacementNamed(context, "/dashboard");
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
